"""Natural voiceover with the open Kokoro-82M model (Apache-2.0), offline."""
import json,re,sys,numpy as np,onnxruntime as ort,soundfile as sf,espeakng_loader
from phonemizer.backend import EspeakBackend
from phonemizer.backend.espeak.wrapper import EspeakWrapper
EspeakWrapper.set_library(espeakng_loader.get_library_path()); EspeakWrapper.set_data_path(espeakng_loader.get_data_path())
_pad="$";_p=';:,.!?¡¿—…"«»“” ';_l='ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz'
_ipa="ɑɐɒæɓʙβɔɕçɗɖðʤəɘɚɛɜɝɞɟʄɡɠɢʛɦɧħɥʜɨɪʝɭɬɫɮʟɱɯɰŋɳɲɴøɵɸθœɶʘɹɺɾɻʀʁɽʂʃʈʧʉʊʋⱱʌɣɤʍχʎʏʑʐʒʔʡʕʢǀǁǂǃˈˌːˑʼʴʰʱʲʷˠˤ˞↓↑→↗↘'̩'ᵻ"
V={c:i for i,c in enumerate([_pad]+list(_p)+list(_l)+list(_ipa))}
be=EspeakBackend('en-gb',preserve_punctuation=True,with_stress=True)
so=ort.SessionOptions();so.intra_op_num_threads=4
S=ort.InferenceSession('model.onnx',so)
def say(text,voice='bf_emma',speed=1.0):
    ph=be.phonemize([text],strip=True)[0]
    for a,b in {'ʲ':'j','r':'ɹ','x':'k','ɬ':'l','tʃ':'ʧ','dʒ':'ʤ','əl̩':'ᵊl'}.items(): ph=ph.replace(a,b)
    ids=[V[c] for c in ph if c in V][:508]
    st=np.fromfile(f'pk/kokoro-js/package/voices/{voice}.bin',dtype=np.float32).reshape(-1,1,256)[len(ids)]
    a=S.run(None,{'input_ids':np.array([[0]+ids+[0]],dtype=np.int64),'style':st,'speed':np.array([speed],dtype=np.float32)})[0].reshape(-1)
    return a,ph
if __name__=='__main__':
    for v in ['bf_emma','bf_isabella','bm_george','bm_fable','af_heart']:
        a,ph=say("Merit Guide helps Bhutanese graduates prepare for the Bhutan Civil Service Examination, the B C S E. Dzongkha, Thimphu and Paro.",v)
        sf.write(f't_{v}.wav',a,24000); print(v,len(a)/24000,ph)
