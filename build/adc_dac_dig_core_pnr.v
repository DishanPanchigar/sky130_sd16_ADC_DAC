module adc_dac_dig_core (adc_bs,
    adc_en,
    adc_valid,
    clk,
    dac_bs,
    dac_en,
    rst_n,
    adc_data,
    dac_data);
 input adc_bs;
 input adc_en;
 output adc_valid;
 input clk;
 output dac_bs;
 input dac_en;
 input rst_n;
 output [15:0] adc_data;
 input [15:0] dac_data;

 wire \u_adc_decim/_0000_ ;
 wire \u_adc_decim/_0001_ ;
 wire \u_adc_decim/_0002_ ;
 wire \u_adc_decim/_0003_ ;
 wire \u_adc_decim/_0004_ ;
 wire \u_adc_decim/_0005_ ;
 wire \u_adc_decim/_0006_ ;
 wire \u_adc_decim/_0007_ ;
 wire \u_adc_decim/_0008_ ;
 wire \u_adc_decim/_0009_ ;
 wire \u_adc_decim/_0010_ ;
 wire \u_adc_decim/_0011_ ;
 wire \u_adc_decim/_0012_ ;
 wire \u_adc_decim/_0013_ ;
 wire \u_adc_decim/_0014_ ;
 wire \u_adc_decim/_0015_ ;
 wire \u_adc_decim/_0016_ ;
 wire \u_adc_decim/_0017_ ;
 wire \u_adc_decim/_0018_ ;
 wire \u_adc_decim/_0019_ ;
 wire \u_adc_decim/_0020_ ;
 wire \u_adc_decim/_0021_ ;
 wire \u_adc_decim/_0022_ ;
 wire \u_adc_decim/_0023_ ;
 wire \u_adc_decim/_0024_ ;
 wire \u_adc_decim/_0025_ ;
 wire \u_adc_decim/_0026_ ;
 wire \u_adc_decim/_0027_ ;
 wire \u_adc_decim/_0028_ ;
 wire \u_adc_decim/_0029_ ;
 wire \u_adc_decim/_0030_ ;
 wire \u_adc_decim/_0031_ ;
 wire \u_adc_decim/_0032_ ;
 wire \u_adc_decim/_0033_ ;
 wire \u_adc_decim/_0034_ ;
 wire \u_adc_decim/_0035_ ;
 wire \u_adc_decim/_0036_ ;
 wire \u_adc_decim/_0037_ ;
 wire \u_adc_decim/_0038_ ;
 wire \u_adc_decim/_0039_ ;
 wire \u_adc_decim/_0040_ ;
 wire \u_adc_decim/_0041_ ;
 wire \u_adc_decim/_0042_ ;
 wire \u_adc_decim/_0043_ ;
 wire \u_adc_decim/_0044_ ;
 wire \u_adc_decim/_0045_ ;
 wire \u_adc_decim/_0046_ ;
 wire \u_adc_decim/_0047_ ;
 wire \u_adc_decim/_0048_ ;
 wire \u_adc_decim/_0049_ ;
 wire \u_adc_decim/_0050_ ;
 wire \u_adc_decim/_0051_ ;
 wire \u_adc_decim/_0052_ ;
 wire \u_adc_decim/_0053_ ;
 wire \u_adc_decim/_0054_ ;
 wire \u_adc_decim/_0055_ ;
 wire \u_adc_decim/_0056_ ;
 wire \u_adc_decim/_0057_ ;
 wire \u_adc_decim/_0058_ ;
 wire \u_adc_decim/_0059_ ;
 wire \u_adc_decim/_0060_ ;
 wire \u_adc_decim/_0061_ ;
 wire \u_adc_decim/_0062_ ;
 wire \u_adc_decim/_0063_ ;
 wire \u_adc_decim/_0064_ ;
 wire \u_adc_decim/_0065_ ;
 wire \u_adc_decim/_0066_ ;
 wire \u_adc_decim/_0067_ ;
 wire \u_adc_decim/_0068_ ;
 wire \u_adc_decim/_0069_ ;
 wire \u_adc_decim/_0070_ ;
 wire \u_adc_decim/_0071_ ;
 wire \u_adc_decim/_0072_ ;
 wire \u_adc_decim/_0073_ ;
 wire \u_adc_decim/_0074_ ;
 wire \u_adc_decim/_0075_ ;
 wire \u_adc_decim/_0076_ ;
 wire \u_adc_decim/_0077_ ;
 wire \u_adc_decim/_0078_ ;
 wire \u_adc_decim/_0079_ ;
 wire \u_adc_decim/_0080_ ;
 wire \u_adc_decim/_0081_ ;
 wire \u_adc_decim/_0082_ ;
 wire \u_adc_decim/_0083_ ;
 wire \u_adc_decim/_0084_ ;
 wire \u_adc_decim/_0085_ ;
 wire \u_adc_decim/_0086_ ;
 wire \u_adc_decim/_0087_ ;
 wire \u_adc_decim/_0088_ ;
 wire \u_adc_decim/_0089_ ;
 wire \u_adc_decim/_0090_ ;
 wire \u_adc_decim/_0091_ ;
 wire \u_adc_decim/_0092_ ;
 wire \u_adc_decim/_0093_ ;
 wire \u_adc_decim/_0094_ ;
 wire \u_adc_decim/_0095_ ;
 wire \u_adc_decim/_0096_ ;
 wire \u_adc_decim/_0097_ ;
 wire \u_adc_decim/_0098_ ;
 wire \u_adc_decim/_0099_ ;
 wire \u_adc_decim/_0100_ ;
 wire \u_adc_decim/_0101_ ;
 wire \u_adc_decim/_0102_ ;
 wire \u_adc_decim/_0103_ ;
 wire \u_adc_decim/_0104_ ;
 wire \u_adc_decim/_0105_ ;
 wire \u_adc_decim/_0106_ ;
 wire \u_adc_decim/_0107_ ;
 wire \u_adc_decim/_0108_ ;
 wire \u_adc_decim/_0109_ ;
 wire \u_adc_decim/_0110_ ;
 wire \u_adc_decim/_0111_ ;
 wire \u_adc_decim/_0112_ ;
 wire \u_adc_decim/_0113_ ;
 wire \u_adc_decim/_0114_ ;
 wire \u_adc_decim/_0115_ ;
 wire \u_adc_decim/_0116_ ;
 wire \u_adc_decim/_0117_ ;
 wire \u_adc_decim/_0118_ ;
 wire \u_adc_decim/_0119_ ;
 wire \u_adc_decim/_0120_ ;
 wire \u_adc_decim/_0121_ ;
 wire \u_adc_decim/_0122_ ;
 wire \u_adc_decim/_0123_ ;
 wire \u_adc_decim/_0124_ ;
 wire \u_adc_decim/_0125_ ;
 wire \u_adc_decim/_0126_ ;
 wire \u_adc_decim/_0127_ ;
 wire \u_adc_decim/_0128_ ;
 wire \u_adc_decim/_0129_ ;
 wire \u_adc_decim/_0130_ ;
 wire \u_adc_decim/_0131_ ;
 wire \u_adc_decim/_0132_ ;
 wire \u_adc_decim/_0133_ ;
 wire \u_adc_decim/_0134_ ;
 wire \u_adc_decim/_0135_ ;
 wire \u_adc_decim/_0136_ ;
 wire \u_adc_decim/_0137_ ;
 wire \u_adc_decim/_0138_ ;
 wire \u_adc_decim/_0139_ ;
 wire \u_adc_decim/_0140_ ;
 wire \u_adc_decim/_0141_ ;
 wire \u_adc_decim/_0142_ ;
 wire \u_adc_decim/_0143_ ;
 wire \u_adc_decim/_0144_ ;
 wire \u_adc_decim/_0145_ ;
 wire \u_adc_decim/_0146_ ;
 wire \u_adc_decim/_0147_ ;
 wire \u_adc_decim/_0148_ ;
 wire \u_adc_decim/_0149_ ;
 wire \u_adc_decim/_0150_ ;
 wire \u_adc_decim/_0151_ ;
 wire \u_adc_decim/_0152_ ;
 wire \u_adc_decim/_0153_ ;
 wire \u_adc_decim/_0154_ ;
 wire \u_adc_decim/_0155_ ;
 wire \u_adc_decim/_0156_ ;
 wire \u_adc_decim/_0157_ ;
 wire \u_adc_decim/_0158_ ;
 wire \u_adc_decim/_0159_ ;
 wire \u_adc_decim/_0160_ ;
 wire \u_adc_decim/_0161_ ;
 wire \u_adc_decim/_0162_ ;
 wire \u_adc_decim/_0163_ ;
 wire \u_adc_decim/_0164_ ;
 wire \u_adc_decim/_0165_ ;
 wire \u_adc_decim/_0166_ ;
 wire \u_adc_decim/_0167_ ;
 wire \u_adc_decim/_0168_ ;
 wire \u_adc_decim/_0169_ ;
 wire \u_adc_decim/_0170_ ;
 wire \u_adc_decim/_0171_ ;
 wire \u_adc_decim/_0172_ ;
 wire \u_adc_decim/_0173_ ;
 wire \u_adc_decim/_0174_ ;
 wire \u_adc_decim/_0175_ ;
 wire \u_adc_decim/_0176_ ;
 wire \u_adc_decim/_0177_ ;
 wire \u_adc_decim/_0178_ ;
 wire \u_adc_decim/_0179_ ;
 wire \u_adc_decim/_0180_ ;
 wire \u_adc_decim/_0181_ ;
 wire \u_adc_decim/_0182_ ;
 wire \u_adc_decim/_0183_ ;
 wire \u_adc_decim/_0184_ ;
 wire \u_adc_decim/_0185_ ;
 wire \u_adc_decim/_0186_ ;
 wire \u_adc_decim/_0187_ ;
 wire \u_adc_decim/_0188_ ;
 wire \u_adc_decim/_0189_ ;
 wire \u_adc_decim/_0190_ ;
 wire \u_adc_decim/_0191_ ;
 wire \u_adc_decim/_0192_ ;
 wire \u_adc_decim/_0193_ ;
 wire \u_adc_decim/_0194_ ;
 wire \u_adc_decim/_0195_ ;
 wire \u_adc_decim/_0196_ ;
 wire \u_adc_decim/_0197_ ;
 wire \u_adc_decim/_0198_ ;
 wire \u_adc_decim/_0199_ ;
 wire \u_adc_decim/_0200_ ;
 wire \u_adc_decim/_0201_ ;
 wire \u_adc_decim/_0202_ ;
 wire \u_adc_decim/_0203_ ;
 wire \u_adc_decim/_0204_ ;
 wire \u_adc_decim/_0205_ ;
 wire \u_adc_decim/_0206_ ;
 wire \u_adc_decim/_0207_ ;
 wire \u_adc_decim/_0208_ ;
 wire \u_adc_decim/_0209_ ;
 wire \u_adc_decim/_0210_ ;
 wire \u_adc_decim/_0211_ ;
 wire \u_adc_decim/_0212_ ;
 wire \u_adc_decim/_0213_ ;
 wire \u_adc_decim/_0214_ ;
 wire \u_adc_decim/_0215_ ;
 wire \u_adc_decim/_0216_ ;
 wire \u_adc_decim/_0217_ ;
 wire \u_adc_decim/_0218_ ;
 wire \u_adc_decim/_0219_ ;
 wire \u_adc_decim/_0220_ ;
 wire \u_adc_decim/_0221_ ;
 wire \u_adc_decim/_0222_ ;
 wire \u_adc_decim/_0223_ ;
 wire \u_adc_decim/_0224_ ;
 wire \u_adc_decim/_0225_ ;
 wire \u_adc_decim/_0226_ ;
 wire \u_adc_decim/_0227_ ;
 wire \u_adc_decim/_0228_ ;
 wire \u_adc_decim/_0229_ ;
 wire \u_adc_decim/_0230_ ;
 wire \u_adc_decim/_0231_ ;
 wire \u_adc_decim/_0232_ ;
 wire \u_adc_decim/_0233_ ;
 wire \u_adc_decim/_0234_ ;
 wire \u_adc_decim/_0235_ ;
 wire \u_adc_decim/_0236_ ;
 wire \u_adc_decim/_0237_ ;
 wire \u_adc_decim/_0238_ ;
 wire \u_adc_decim/_0239_ ;
 wire \u_adc_decim/_0240_ ;
 wire \u_adc_decim/_0241_ ;
 wire \u_adc_decim/_0242_ ;
 wire \u_adc_decim/_0243_ ;
 wire \u_adc_decim/_0244_ ;
 wire \u_adc_decim/_0245_ ;
 wire \u_adc_decim/_0246_ ;
 wire \u_adc_decim/_0247_ ;
 wire \u_adc_decim/_0248_ ;
 wire \u_adc_decim/_0249_ ;
 wire \u_adc_decim/_0250_ ;
 wire \u_adc_decim/_0251_ ;
 wire \u_adc_decim/_0252_ ;
 wire \u_adc_decim/_0253_ ;
 wire \u_adc_decim/_0254_ ;
 wire \u_adc_decim/_0255_ ;
 wire \u_adc_decim/_0256_ ;
 wire \u_adc_decim/_0257_ ;
 wire \u_adc_decim/_0258_ ;
 wire \u_adc_decim/_0259_ ;
 wire \u_adc_decim/_0260_ ;
 wire \u_adc_decim/_0261_ ;
 wire \u_adc_decim/_0262_ ;
 wire \u_adc_decim/_0263_ ;
 wire \u_adc_decim/_0264_ ;
 wire \u_adc_decim/_0265_ ;
 wire \u_adc_decim/_0266_ ;
 wire \u_adc_decim/_0267_ ;
 wire \u_adc_decim/_0268_ ;
 wire \u_adc_decim/_0269_ ;
 wire \u_adc_decim/_0270_ ;
 wire \u_adc_decim/_0271_ ;
 wire \u_adc_decim/_0272_ ;
 wire \u_adc_decim/_0273_ ;
 wire \u_adc_decim/_0274_ ;
 wire \u_adc_decim/_0275_ ;
 wire \u_adc_decim/_0276_ ;
 wire \u_adc_decim/_0277_ ;
 wire \u_adc_decim/_0278_ ;
 wire \u_adc_decim/_0279_ ;
 wire \u_adc_decim/_0280_ ;
 wire \u_adc_decim/_0281_ ;
 wire \u_adc_decim/_0282_ ;
 wire \u_adc_decim/_0283_ ;
 wire \u_adc_decim/_0284_ ;
 wire \u_adc_decim/_0285_ ;
 wire \u_adc_decim/_0286_ ;
 wire \u_adc_decim/_0287_ ;
 wire \u_adc_decim/_0288_ ;
 wire \u_adc_decim/_0289_ ;
 wire \u_adc_decim/_0290_ ;
 wire \u_adc_decim/_0291_ ;
 wire \u_adc_decim/_0292_ ;
 wire \u_adc_decim/_0293_ ;
 wire \u_adc_decim/_0294_ ;
 wire \u_adc_decim/_0295_ ;
 wire \u_adc_decim/_0296_ ;
 wire \u_adc_decim/_0297_ ;
 wire \u_adc_decim/_0298_ ;
 wire \u_adc_decim/_0299_ ;
 wire \u_adc_decim/_0300_ ;
 wire \u_adc_decim/_0301_ ;
 wire \u_adc_decim/_0302_ ;
 wire \u_adc_decim/_0303_ ;
 wire \u_adc_decim/_0304_ ;
 wire \u_adc_decim/_0305_ ;
 wire \u_adc_decim/_0306_ ;
 wire \u_adc_decim/_0307_ ;
 wire \u_adc_decim/_0308_ ;
 wire \u_adc_decim/_0309_ ;
 wire \u_adc_decim/_0310_ ;
 wire \u_adc_decim/_0311_ ;
 wire \u_adc_decim/_0312_ ;
 wire \u_adc_decim/_0313_ ;
 wire \u_adc_decim/_0314_ ;
 wire \u_adc_decim/_0315_ ;
 wire \u_adc_decim/_0316_ ;
 wire \u_adc_decim/_0317_ ;
 wire \u_adc_decim/_0318_ ;
 wire \u_adc_decim/_0319_ ;
 wire \u_adc_decim/_0320_ ;
 wire \u_adc_decim/_0321_ ;
 wire \u_adc_decim/_0322_ ;
 wire \u_adc_decim/_0323_ ;
 wire \u_adc_decim/_0324_ ;
 wire \u_adc_decim/_0325_ ;
 wire \u_adc_decim/_0326_ ;
 wire \u_adc_decim/_0327_ ;
 wire \u_adc_decim/_0328_ ;
 wire \u_adc_decim/_0329_ ;
 wire \u_adc_decim/_0330_ ;
 wire \u_adc_decim/_0331_ ;
 wire \u_adc_decim/_0332_ ;
 wire \u_adc_decim/_0333_ ;
 wire \u_adc_decim/_0334_ ;
 wire \u_adc_decim/_0335_ ;
 wire \u_adc_decim/_0336_ ;
 wire \u_adc_decim/_0337_ ;
 wire \u_adc_decim/_0338_ ;
 wire \u_adc_decim/_0339_ ;
 wire \u_adc_decim/_0340_ ;
 wire \u_adc_decim/_0341_ ;
 wire \u_adc_decim/_0342_ ;
 wire \u_adc_decim/_0343_ ;
 wire \u_adc_decim/_0344_ ;
 wire \u_adc_decim/_0345_ ;
 wire \u_adc_decim/_0346_ ;
 wire \u_adc_decim/_0347_ ;
 wire \u_adc_decim/_0348_ ;
 wire \u_adc_decim/_0349_ ;
 wire \u_adc_decim/_0350_ ;
 wire \u_adc_decim/_0351_ ;
 wire \u_adc_decim/_0352_ ;
 wire \u_adc_decim/_0353_ ;
 wire \u_adc_decim/_0354_ ;
 wire \u_adc_decim/_0355_ ;
 wire \u_adc_decim/_0356_ ;
 wire \u_adc_decim/_0357_ ;
 wire \u_adc_decim/_0358_ ;
 wire \u_adc_decim/_0359_ ;
 wire \u_adc_decim/_0360_ ;
 wire \u_adc_decim/_0361_ ;
 wire \u_adc_decim/_0362_ ;
 wire \u_adc_decim/_0363_ ;
 wire \u_adc_decim/_0364_ ;
 wire \u_adc_decim/_0365_ ;
 wire \u_adc_decim/_0366_ ;
 wire \u_adc_decim/_0367_ ;
 wire \u_adc_decim/_0368_ ;
 wire \u_adc_decim/_0369_ ;
 wire \u_adc_decim/_0370_ ;
 wire \u_adc_decim/_0371_ ;
 wire \u_adc_decim/_0372_ ;
 wire \u_adc_decim/_0373_ ;
 wire \u_adc_decim/_0374_ ;
 wire \u_adc_decim/_0375_ ;
 wire \u_adc_decim/_0376_ ;
 wire \u_adc_decim/_0377_ ;
 wire \u_adc_decim/_0378_ ;
 wire \u_adc_decim/_0379_ ;
 wire \u_adc_decim/_0380_ ;
 wire \u_adc_decim/_0381_ ;
 wire \u_adc_decim/_0382_ ;
 wire \u_adc_decim/_0383_ ;
 wire \u_adc_decim/_0384_ ;
 wire \u_adc_decim/_0385_ ;
 wire \u_adc_decim/_0386_ ;
 wire \u_adc_decim/_0387_ ;
 wire \u_adc_decim/_0388_ ;
 wire \u_adc_decim/_0389_ ;
 wire \u_adc_decim/_0390_ ;
 wire \u_adc_decim/_0391_ ;
 wire \u_adc_decim/_0392_ ;
 wire \u_adc_decim/_0393_ ;
 wire \u_adc_decim/_0394_ ;
 wire \u_adc_decim/_0395_ ;
 wire \u_adc_decim/_0396_ ;
 wire \u_adc_decim/_0397_ ;
 wire \u_adc_decim/_0398_ ;
 wire \u_adc_decim/_0399_ ;
 wire \u_adc_decim/_0400_ ;
 wire \u_adc_decim/_0401_ ;
 wire \u_adc_decim/_0402_ ;
 wire \u_adc_decim/_0403_ ;
 wire \u_adc_decim/_0404_ ;
 wire \u_adc_decim/_0405_ ;
 wire \u_adc_decim/_0406_ ;
 wire \u_adc_decim/_0407_ ;
 wire \u_adc_decim/_0408_ ;
 wire \u_adc_decim/_0409_ ;
 wire \u_adc_decim/_0410_ ;
 wire \u_adc_decim/_0411_ ;
 wire \u_adc_decim/_0412_ ;
 wire \u_adc_decim/_0413_ ;
 wire \u_adc_decim/_0414_ ;
 wire \u_adc_decim/_0415_ ;
 wire \u_adc_decim/_0416_ ;
 wire \u_adc_decim/_0417_ ;
 wire \u_adc_decim/_0418_ ;
 wire \u_adc_decim/_0419_ ;
 wire \u_adc_decim/_0420_ ;
 wire \u_adc_decim/_0421_ ;
 wire \u_adc_decim/_0422_ ;
 wire \u_adc_decim/_0423_ ;
 wire \u_adc_decim/_0424_ ;
 wire \u_adc_decim/_0425_ ;
 wire \u_adc_decim/_0426_ ;
 wire \u_adc_decim/_0427_ ;
 wire \u_adc_decim/_0428_ ;
 wire \u_adc_decim/_0429_ ;
 wire \u_adc_decim/_0430_ ;
 wire \u_adc_decim/_0431_ ;
 wire \u_adc_decim/_0432_ ;
 wire \u_adc_decim/_0433_ ;
 wire \u_adc_decim/_0434_ ;
 wire \u_adc_decim/_0435_ ;
 wire \u_adc_decim/_0436_ ;
 wire \u_adc_decim/_0437_ ;
 wire \u_adc_decim/_0438_ ;
 wire \u_adc_decim/_0439_ ;
 wire \u_adc_decim/_0440_ ;
 wire \u_adc_decim/_0441_ ;
 wire \u_adc_decim/_0442_ ;
 wire \u_adc_decim/_0443_ ;
 wire \u_adc_decim/_0444_ ;
 wire \u_adc_decim/_0445_ ;
 wire \u_adc_decim/_0446_ ;
 wire \u_adc_decim/_0447_ ;
 wire \u_adc_decim/_0448_ ;
 wire \u_adc_decim/_0449_ ;
 wire \u_adc_decim/_0450_ ;
 wire \u_adc_decim/_0451_ ;
 wire \u_adc_decim/_0452_ ;
 wire \u_adc_decim/_0453_ ;
 wire \u_adc_decim/_0454_ ;
 wire \u_adc_decim/_0455_ ;
 wire \u_adc_decim/_0456_ ;
 wire \u_adc_decim/_0457_ ;
 wire \u_adc_decim/_0458_ ;
 wire \u_adc_decim/_0459_ ;
 wire \u_adc_decim/_0460_ ;
 wire \u_adc_decim/_0461_ ;
 wire \u_adc_decim/_0462_ ;
 wire \u_adc_decim/_0463_ ;
 wire \u_adc_decim/_0464_ ;
 wire \u_adc_decim/_0465_ ;
 wire \u_adc_decim/_0466_ ;
 wire \u_adc_decim/_0467_ ;
 wire \u_adc_decim/_0468_ ;
 wire \u_adc_decim/_0469_ ;
 wire \u_adc_decim/_0470_ ;
 wire \u_adc_decim/_0471_ ;
 wire \u_adc_decim/_0472_ ;
 wire \u_adc_decim/_0473_ ;
 wire \u_adc_decim/_0474_ ;
 wire \u_adc_decim/_0475_ ;
 wire \u_adc_decim/_0476_ ;
 wire \u_adc_decim/_0477_ ;
 wire \u_adc_decim/_0478_ ;
 wire \u_adc_decim/_0479_ ;
 wire \u_adc_decim/_0480_ ;
 wire \u_adc_decim/_0481_ ;
 wire \u_adc_decim/_0482_ ;
 wire \u_adc_decim/_0483_ ;
 wire \u_adc_decim/_0484_ ;
 wire \u_adc_decim/_0485_ ;
 wire \u_adc_decim/_0486_ ;
 wire \u_adc_decim/_0487_ ;
 wire \u_adc_decim/_0488_ ;
 wire \u_adc_decim/_0489_ ;
 wire \u_adc_decim/_0490_ ;
 wire \u_adc_decim/_0491_ ;
 wire \u_adc_decim/_0492_ ;
 wire \u_adc_decim/_0493_ ;
 wire \u_adc_decim/_0494_ ;
 wire \u_adc_decim/_0495_ ;
 wire \u_adc_decim/_0496_ ;
 wire \u_adc_decim/_0497_ ;
 wire \u_adc_decim/_0498_ ;
 wire \u_adc_decim/_0499_ ;
 wire \u_adc_decim/_0500_ ;
 wire \u_adc_decim/_0501_ ;
 wire \u_adc_decim/_0502_ ;
 wire \u_adc_decim/_0503_ ;
 wire \u_adc_decim/_0504_ ;
 wire \u_adc_decim/_0505_ ;
 wire \u_adc_decim/_0506_ ;
 wire \u_adc_decim/_0507_ ;
 wire \u_adc_decim/_0508_ ;
 wire \u_adc_decim/_0509_ ;
 wire \u_adc_decim/_0510_ ;
 wire \u_adc_decim/_0511_ ;
 wire \u_adc_decim/_0512_ ;
 wire \u_adc_decim/_0513_ ;
 wire \u_adc_decim/_0514_ ;
 wire \u_adc_decim/_0515_ ;
 wire \u_adc_decim/_0516_ ;
 wire \u_adc_decim/_0517_ ;
 wire \u_adc_decim/_0518_ ;
 wire \u_adc_decim/_0519_ ;
 wire \u_adc_decim/_0520_ ;
 wire \u_adc_decim/_0521_ ;
 wire \u_adc_decim/_0522_ ;
 wire \u_adc_decim/_0523_ ;
 wire \u_adc_decim/_0524_ ;
 wire \u_adc_decim/_0525_ ;
 wire \u_adc_decim/_0526_ ;
 wire \u_adc_decim/_0527_ ;
 wire \u_adc_decim/_0528_ ;
 wire \u_adc_decim/_0529_ ;
 wire \u_adc_decim/_0530_ ;
 wire \u_adc_decim/_0531_ ;
 wire \u_adc_decim/_0532_ ;
 wire \u_adc_decim/_0533_ ;
 wire \u_adc_decim/_0534_ ;
 wire \u_adc_decim/_0535_ ;
 wire \u_adc_decim/_0536_ ;
 wire \u_adc_decim/_0537_ ;
 wire \u_adc_decim/_0538_ ;
 wire \u_adc_decim/_0539_ ;
 wire \u_adc_decim/_0540_ ;
 wire \u_adc_decim/_0541_ ;
 wire \u_adc_decim/_0542_ ;
 wire \u_adc_decim/_0543_ ;
 wire \u_adc_decim/_0544_ ;
 wire \u_adc_decim/_0545_ ;
 wire \u_adc_decim/_0546_ ;
 wire \u_adc_decim/_0547_ ;
 wire \u_adc_decim/_0548_ ;
 wire \u_adc_decim/_0549_ ;
 wire \u_adc_decim/_0550_ ;
 wire \u_adc_decim/_0551_ ;
 wire \u_adc_decim/_0552_ ;
 wire \u_adc_decim/_0553_ ;
 wire \u_adc_decim/_0554_ ;
 wire \u_adc_decim/_0555_ ;
 wire \u_adc_decim/_0556_ ;
 wire \u_adc_decim/_0557_ ;
 wire \u_adc_decim/_0558_ ;
 wire \u_adc_decim/_0559_ ;
 wire \u_adc_decim/_0560_ ;
 wire \u_adc_decim/_0561_ ;
 wire \u_adc_decim/_0562_ ;
 wire \u_adc_decim/_0563_ ;
 wire \u_adc_decim/_0564_ ;
 wire \u_adc_decim/_0565_ ;
 wire \u_adc_decim/_0566_ ;
 wire \u_adc_decim/_0567_ ;
 wire \u_adc_decim/_0568_ ;
 wire \u_adc_decim/_0569_ ;
 wire \u_adc_decim/_0570_ ;
 wire \u_adc_decim/_0571_ ;
 wire \u_adc_decim/_0572_ ;
 wire \u_adc_decim/_0573_ ;
 wire \u_adc_decim/_0574_ ;
 wire \u_adc_decim/_0575_ ;
 wire \u_adc_decim/_0576_ ;
 wire \u_adc_decim/_0577_ ;
 wire \u_adc_decim/_0578_ ;
 wire \u_adc_decim/_0579_ ;
 wire \u_adc_decim/_0580_ ;
 wire \u_adc_decim/_0581_ ;
 wire \u_adc_decim/_0582_ ;
 wire \u_adc_decim/_0583_ ;
 wire \u_adc_decim/_0584_ ;
 wire \u_adc_decim/_0585_ ;
 wire \u_adc_decim/_0586_ ;
 wire \u_adc_decim/_0587_ ;
 wire \u_adc_decim/_0588_ ;
 wire \u_adc_decim/_0589_ ;
 wire \u_adc_decim/_0590_ ;
 wire \u_adc_decim/_0591_ ;
 wire \u_adc_decim/_0592_ ;
 wire \u_adc_decim/_0593_ ;
 wire \u_adc_decim/_0594_ ;
 wire \u_adc_decim/_0595_ ;
 wire \u_adc_decim/_0596_ ;
 wire \u_adc_decim/_0597_ ;
 wire \u_adc_decim/_0598_ ;
 wire \u_adc_decim/_0599_ ;
 wire \u_adc_decim/_0600_ ;
 wire \u_adc_decim/_0601_ ;
 wire \u_adc_decim/_0602_ ;
 wire \u_adc_decim/_0603_ ;
 wire \u_adc_decim/_0604_ ;
 wire \u_adc_decim/_0605_ ;
 wire \u_adc_decim/_0606_ ;
 wire \u_adc_decim/_0607_ ;
 wire \u_adc_decim/_0608_ ;
 wire \u_adc_decim/_0609_ ;
 wire \u_adc_decim/_0610_ ;
 wire \u_adc_decim/_0611_ ;
 wire \u_adc_decim/_0612_ ;
 wire \u_adc_decim/_0613_ ;
 wire \u_adc_decim/_0614_ ;
 wire \u_adc_decim/_0615_ ;
 wire \u_adc_decim/_0616_ ;
 wire \u_adc_decim/_0617_ ;
 wire \u_adc_decim/_0618_ ;
 wire \u_adc_decim/_0619_ ;
 wire \u_adc_decim/_0620_ ;
 wire \u_adc_decim/_0621_ ;
 wire \u_adc_decim/_0622_ ;
 wire \u_adc_decim/_0623_ ;
 wire \u_adc_decim/_0624_ ;
 wire \u_adc_decim/_0625_ ;
 wire \u_adc_decim/_0626_ ;
 wire \u_adc_decim/_0627_ ;
 wire \u_adc_decim/_0628_ ;
 wire \u_adc_decim/_0629_ ;
 wire \u_adc_decim/_0630_ ;
 wire \u_adc_decim/_0631_ ;
 wire \u_adc_decim/_0632_ ;
 wire \u_adc_decim/_0633_ ;
 wire \u_adc_decim/_0634_ ;
 wire \u_adc_decim/_0635_ ;
 wire \u_adc_decim/_0636_ ;
 wire \u_adc_decim/_0637_ ;
 wire \u_adc_decim/_0638_ ;
 wire \u_adc_decim/_0639_ ;
 wire \u_adc_decim/_0640_ ;
 wire \u_adc_decim/_0641_ ;
 wire \u_adc_decim/_0642_ ;
 wire \u_adc_decim/_0643_ ;
 wire \u_adc_decim/_0644_ ;
 wire \u_adc_decim/_0645_ ;
 wire \u_adc_decim/_0646_ ;
 wire \u_adc_decim/_0647_ ;
 wire \u_adc_decim/_0648_ ;
 wire \u_adc_decim/_0649_ ;
 wire \u_adc_decim/_0650_ ;
 wire \u_adc_decim/_0651_ ;
 wire \u_adc_decim/_0652_ ;
 wire \u_adc_decim/_0653_ ;
 wire \u_adc_decim/_0654_ ;
 wire \u_adc_decim/_0655_ ;
 wire \u_adc_decim/_0656_ ;
 wire \u_adc_decim/_0657_ ;
 wire \u_adc_decim/_0658_ ;
 wire \u_adc_decim/_0659_ ;
 wire \u_adc_decim/_0660_ ;
 wire \u_adc_decim/_0661_ ;
 wire \u_adc_decim/_0662_ ;
 wire \u_adc_decim/_0663_ ;
 wire \u_adc_decim/_0664_ ;
 wire \u_adc_decim/_0665_ ;
 wire \u_adc_decim/_0666_ ;
 wire \u_adc_decim/_0667_ ;
 wire \u_adc_decim/_0668_ ;
 wire \u_adc_decim/_0669_ ;
 wire \u_adc_decim/_0670_ ;
 wire \u_adc_decim/_0671_ ;
 wire \u_adc_decim/_0672_ ;
 wire \u_adc_decim/_0673_ ;
 wire \u_adc_decim/_0674_ ;
 wire \u_adc_decim/_0675_ ;
 wire \u_adc_decim/_0676_ ;
 wire \u_adc_decim/_0677_ ;
 wire \u_adc_decim/_0678_ ;
 wire \u_adc_decim/_0679_ ;
 wire \u_adc_decim/_0680_ ;
 wire \u_adc_decim/_0681_ ;
 wire \u_adc_decim/_0682_ ;
 wire \u_adc_decim/_0683_ ;
 wire \u_adc_decim/_0684_ ;
 wire \u_adc_decim/_0685_ ;
 wire \u_adc_decim/_0686_ ;
 wire \u_adc_decim/_0687_ ;
 wire \u_adc_decim/_0688_ ;
 wire \u_adc_decim/_0689_ ;
 wire \u_adc_decim/_0690_ ;
 wire \u_adc_decim/_0691_ ;
 wire \u_adc_decim/_0692_ ;
 wire \u_adc_decim/_0693_ ;
 wire \u_adc_decim/_0694_ ;
 wire \u_adc_decim/_0695_ ;
 wire \u_adc_decim/_0696_ ;
 wire \u_adc_decim/_0697_ ;
 wire \u_adc_decim/_0698_ ;
 wire \u_adc_decim/_0699_ ;
 wire \u_adc_decim/_0700_ ;
 wire \u_adc_decim/_0701_ ;
 wire \u_adc_decim/_0702_ ;
 wire \u_adc_decim/_0703_ ;
 wire \u_adc_decim/_0704_ ;
 wire \u_adc_decim/_0705_ ;
 wire \u_adc_decim/_0706_ ;
 wire \u_adc_decim/_0707_ ;
 wire \u_adc_decim/_0708_ ;
 wire \u_adc_decim/_0709_ ;
 wire \u_adc_decim/_0710_ ;
 wire \u_adc_decim/_0711_ ;
 wire \u_adc_decim/_0712_ ;
 wire \u_adc_decim/_0713_ ;
 wire \u_adc_decim/_0714_ ;
 wire \u_adc_decim/_0715_ ;
 wire \u_adc_decim/_0716_ ;
 wire \u_adc_decim/_0717_ ;
 wire \u_adc_decim/_0718_ ;
 wire \u_adc_decim/_0719_ ;
 wire \u_adc_decim/_0720_ ;
 wire \u_adc_decim/_0721_ ;
 wire \u_adc_decim/_0722_ ;
 wire \u_adc_decim/_0723_ ;
 wire \u_adc_decim/_0724_ ;
 wire \u_adc_decim/_0725_ ;
 wire \u_adc_decim/_0726_ ;
 wire \u_adc_decim/_0727_ ;
 wire \u_adc_decim/_0728_ ;
 wire \u_adc_decim/_0729_ ;
 wire \u_adc_decim/_0730_ ;
 wire \u_adc_decim/_0731_ ;
 wire \u_adc_decim/_0732_ ;
 wire \u_adc_decim/_0733_ ;
 wire \u_adc_decim/_0734_ ;
 wire \u_adc_decim/_0735_ ;
 wire \u_adc_decim/_0736_ ;
 wire \u_adc_decim/_0737_ ;
 wire \u_adc_decim/_0738_ ;
 wire \u_adc_decim/_0739_ ;
 wire \u_adc_decim/_0740_ ;
 wire \u_adc_decim/_0741_ ;
 wire \u_adc_decim/_0742_ ;
 wire \u_adc_decim/_0743_ ;
 wire \u_adc_decim/_0744_ ;
 wire \u_adc_decim/_0745_ ;
 wire \u_adc_decim/_0746_ ;
 wire \u_adc_decim/_0747_ ;
 wire \u_adc_decim/_0748_ ;
 wire \u_adc_decim/_0749_ ;
 wire \u_adc_decim/_0750_ ;
 wire \u_adc_decim/_0751_ ;
 wire \u_adc_decim/_0752_ ;
 wire \u_adc_decim/_0753_ ;
 wire \u_adc_decim/_0754_ ;
 wire \u_adc_decim/_0755_ ;
 wire \u_adc_decim/_0756_ ;
 wire \u_adc_decim/_0757_ ;
 wire \u_adc_decim/_0758_ ;
 wire \u_adc_decim/_0759_ ;
 wire \u_adc_decim/_0760_ ;
 wire \u_adc_decim/_0761_ ;
 wire \u_adc_decim/_0762_ ;
 wire \u_adc_decim/_0763_ ;
 wire \u_adc_decim/_0764_ ;
 wire \u_adc_decim/_0765_ ;
 wire \u_adc_decim/_0766_ ;
 wire \u_adc_decim/_0767_ ;
 wire \u_adc_decim/_0768_ ;
 wire \u_adc_decim/_0769_ ;
 wire \u_adc_decim/_0770_ ;
 wire \u_adc_decim/_0771_ ;
 wire \u_adc_decim/_0772_ ;
 wire \u_adc_decim/_0773_ ;
 wire \u_adc_decim/_0774_ ;
 wire \u_adc_decim/_0775_ ;
 wire \u_adc_decim/_0776_ ;
 wire \u_adc_decim/_0777_ ;
 wire \u_adc_decim/_0778_ ;
 wire \u_adc_decim/_0779_ ;
 wire \u_adc_decim/_0780_ ;
 wire \u_adc_decim/_0781_ ;
 wire \u_adc_decim/_0782_ ;
 wire \u_adc_decim/_0783_ ;
 wire \u_adc_decim/_0784_ ;
 wire \u_adc_decim/_0785_ ;
 wire \u_adc_decim/_0786_ ;
 wire \u_adc_decim/_0787_ ;
 wire \u_adc_decim/_0788_ ;
 wire \u_adc_decim/_0789_ ;
 wire \u_adc_decim/_0790_ ;
 wire \u_adc_decim/_0791_ ;
 wire \u_adc_decim/_0792_ ;
 wire \u_adc_decim/_0793_ ;
 wire \u_adc_decim/_0794_ ;
 wire \u_adc_decim/_0795_ ;
 wire \u_adc_decim/_0796_ ;
 wire \u_adc_decim/_0797_ ;
 wire \u_adc_decim/_0798_ ;
 wire \u_adc_decim/_0799_ ;
 wire \u_adc_decim/_0800_ ;
 wire \u_adc_decim/_0801_ ;
 wire \u_adc_decim/_0802_ ;
 wire \u_adc_decim/_0803_ ;
 wire \u_adc_decim/_0804_ ;
 wire \u_adc_decim/_0805_ ;
 wire \u_adc_decim/_0806_ ;
 wire \u_adc_decim/_0807_ ;
 wire \u_adc_decim/_0808_ ;
 wire \u_adc_decim/_0809_ ;
 wire \u_adc_decim/_0810_ ;
 wire \u_adc_decim/_0811_ ;
 wire \u_adc_decim/_0812_ ;
 wire \u_adc_decim/_0813_ ;
 wire \u_adc_decim/_0814_ ;
 wire \u_adc_decim/_0815_ ;
 wire \u_adc_decim/_0816_ ;
 wire \u_adc_decim/_0817_ ;
 wire \u_adc_decim/_0818_ ;
 wire \u_adc_decim/_0819_ ;
 wire \u_adc_decim/_0820_ ;
 wire \u_adc_decim/_0821_ ;
 wire \u_adc_decim/_0822_ ;
 wire \u_adc_decim/_0823_ ;
 wire \u_adc_decim/_0824_ ;
 wire \u_adc_decim/_0825_ ;
 wire \u_adc_decim/_0826_ ;
 wire \u_adc_decim/_0827_ ;
 wire \u_adc_decim/_0828_ ;
 wire \u_adc_decim/_0829_ ;
 wire \u_adc_decim/_0830_ ;
 wire \u_adc_decim/_0831_ ;
 wire \u_adc_decim/_0832_ ;
 wire \u_adc_decim/_0833_ ;
 wire \u_adc_decim/_0834_ ;
 wire \u_adc_decim/_0835_ ;
 wire \u_adc_decim/_0836_ ;
 wire \u_adc_decim/_0837_ ;
 wire \u_adc_decim/_0838_ ;
 wire \u_adc_decim/_0839_ ;
 wire \u_adc_decim/_0840_ ;
 wire \u_adc_decim/_0841_ ;
 wire \u_adc_decim/_0842_ ;
 wire \u_adc_decim/_0843_ ;
 wire \u_adc_decim/_0844_ ;
 wire \u_adc_decim/_0845_ ;
 wire \u_adc_decim/_0846_ ;
 wire \u_adc_decim/_0847_ ;
 wire \u_adc_decim/_0848_ ;
 wire \u_adc_decim/_0849_ ;
 wire \u_adc_decim/_0850_ ;
 wire \u_adc_decim/_0851_ ;
 wire \u_adc_decim/_0852_ ;
 wire \u_adc_decim/_0853_ ;
 wire \u_adc_decim/_0854_ ;
 wire \u_adc_decim/_0855_ ;
 wire \u_adc_decim/_0856_ ;
 wire \u_adc_decim/_0857_ ;
 wire \u_adc_decim/_0858_ ;
 wire \u_adc_decim/_0859_ ;
 wire \u_adc_decim/_0860_ ;
 wire \u_adc_decim/_0861_ ;
 wire \u_adc_decim/_0862_ ;
 wire \u_adc_decim/_0863_ ;
 wire \u_adc_decim/_0864_ ;
 wire \u_adc_decim/_0865_ ;
 wire \u_adc_decim/_0866_ ;
 wire \u_adc_decim/_0867_ ;
 wire \u_adc_decim/_0868_ ;
 wire \u_adc_decim/_0869_ ;
 wire \u_adc_decim/_0870_ ;
 wire \u_adc_decim/_0871_ ;
 wire \u_adc_decim/_0872_ ;
 wire \u_adc_decim/_0873_ ;
 wire \u_adc_decim/_0874_ ;
 wire \u_adc_decim/_0875_ ;
 wire \u_adc_decim/_0876_ ;
 wire \u_adc_decim/_0877_ ;
 wire \u_adc_decim/_0878_ ;
 wire \u_adc_decim/_0879_ ;
 wire \u_adc_decim/_0880_ ;
 wire \u_adc_decim/_0881_ ;
 wire \u_adc_decim/_0882_ ;
 wire \u_adc_decim/_0883_ ;
 wire \u_adc_decim/_0884_ ;
 wire \u_adc_decim/_0885_ ;
 wire \u_adc_decim/_0886_ ;
 wire \u_adc_decim/_0887_ ;
 wire \u_adc_decim/_0888_ ;
 wire \u_adc_decim/_0889_ ;
 wire \u_adc_decim/_0890_ ;
 wire \u_adc_decim/_0891_ ;
 wire \u_adc_decim/_0892_ ;
 wire \u_adc_decim/_0893_ ;
 wire \u_adc_decim/_0894_ ;
 wire \u_adc_decim/_0895_ ;
 wire \u_adc_decim/_0896_ ;
 wire \u_adc_decim/_0897_ ;
 wire \u_adc_decim/_0898_ ;
 wire \u_adc_decim/_0899_ ;
 wire \u_adc_decim/_0900_ ;
 wire \u_adc_decim/_0901_ ;
 wire \u_adc_decim/_0902_ ;
 wire \u_adc_decim/_0903_ ;
 wire \u_adc_decim/_0904_ ;
 wire \u_adc_decim/_0905_ ;
 wire \u_adc_decim/_0906_ ;
 wire \u_adc_decim/_0907_ ;
 wire \u_adc_decim/_0908_ ;
 wire \u_adc_decim/_0909_ ;
 wire \u_adc_decim/_0910_ ;
 wire \u_adc_decim/_0911_ ;
 wire \u_adc_decim/_0912_ ;
 wire \u_adc_decim/_0913_ ;
 wire \u_adc_decim/_0914_ ;
 wire \u_adc_decim/_0915_ ;
 wire \u_adc_decim/_0916_ ;
 wire \u_adc_decim/_0917_ ;
 wire \u_adc_decim/_0918_ ;
 wire \u_adc_decim/_0919_ ;
 wire \u_adc_decim/_0920_ ;
 wire \u_adc_decim/_0921_ ;
 wire \u_adc_decim/_0922_ ;
 wire \u_adc_decim/_0923_ ;
 wire \u_adc_decim/_0924_ ;
 wire \u_adc_decim/_0925_ ;
 wire \u_adc_decim/_0926_ ;
 wire \u_adc_decim/_0927_ ;
 wire \u_adc_decim/_0928_ ;
 wire \u_adc_decim/_0929_ ;
 wire \u_adc_decim/_0930_ ;
 wire \u_adc_decim/_0931_ ;
 wire \u_adc_decim/_0932_ ;
 wire \u_adc_decim/_0933_ ;
 wire \u_adc_decim/_0934_ ;
 wire \u_adc_decim/_0935_ ;
 wire \u_adc_decim/_0936_ ;
 wire \u_adc_decim/_0937_ ;
 wire \u_adc_decim/_0938_ ;
 wire \u_adc_decim/_0939_ ;
 wire \u_adc_decim/_0940_ ;
 wire \u_adc_decim/_0941_ ;
 wire \u_adc_decim/_0942_ ;
 wire \u_adc_decim/_0943_ ;
 wire \u_adc_decim/_0944_ ;
 wire \u_adc_decim/_0945_ ;
 wire \u_adc_decim/_0946_ ;
 wire \u_adc_decim/_0947_ ;
 wire \u_adc_decim/_0948_ ;
 wire \u_adc_decim/_0949_ ;
 wire \u_adc_decim/_0950_ ;
 wire \u_adc_decim/_0951_ ;
 wire \u_adc_decim/_0952_ ;
 wire \u_adc_decim/_0953_ ;
 wire \u_adc_decim/_0954_ ;
 wire \u_adc_decim/_0955_ ;
 wire \u_adc_decim/_0956_ ;
 wire \u_adc_decim/_0957_ ;
 wire \u_adc_decim/_0958_ ;
 wire \u_adc_decim/comb1_r[0] ;
 wire \u_adc_decim/comb1_r[10] ;
 wire \u_adc_decim/comb1_r[11] ;
 wire \u_adc_decim/comb1_r[12] ;
 wire \u_adc_decim/comb1_r[13] ;
 wire \u_adc_decim/comb1_r[14] ;
 wire \u_adc_decim/comb1_r[15] ;
 wire \u_adc_decim/comb1_r[16] ;
 wire \u_adc_decim/comb1_r[17] ;
 wire \u_adc_decim/comb1_r[18] ;
 wire \u_adc_decim/comb1_r[19] ;
 wire \u_adc_decim/comb1_r[1] ;
 wire \u_adc_decim/comb1_r[20] ;
 wire \u_adc_decim/comb1_r[21] ;
 wire \u_adc_decim/comb1_r[22] ;
 wire \u_adc_decim/comb1_r[23] ;
 wire \u_adc_decim/comb1_r[24] ;
 wire \u_adc_decim/comb1_r[2] ;
 wire \u_adc_decim/comb1_r[3] ;
 wire \u_adc_decim/comb1_r[4] ;
 wire \u_adc_decim/comb1_r[5] ;
 wire \u_adc_decim/comb1_r[6] ;
 wire \u_adc_decim/comb1_r[7] ;
 wire \u_adc_decim/comb1_r[8] ;
 wire \u_adc_decim/comb1_r[9] ;
 wire \u_adc_decim/comb2_r[0] ;
 wire \u_adc_decim/comb2_r[10] ;
 wire \u_adc_decim/comb2_r[11] ;
 wire \u_adc_decim/comb2_r[12] ;
 wire \u_adc_decim/comb2_r[13] ;
 wire \u_adc_decim/comb2_r[14] ;
 wire \u_adc_decim/comb2_r[15] ;
 wire \u_adc_decim/comb2_r[16] ;
 wire \u_adc_decim/comb2_r[17] ;
 wire \u_adc_decim/comb2_r[18] ;
 wire \u_adc_decim/comb2_r[19] ;
 wire \u_adc_decim/comb2_r[1] ;
 wire \u_adc_decim/comb2_r[20] ;
 wire \u_adc_decim/comb2_r[21] ;
 wire \u_adc_decim/comb2_r[22] ;
 wire \u_adc_decim/comb2_r[23] ;
 wire \u_adc_decim/comb2_r[24] ;
 wire \u_adc_decim/comb2_r[2] ;
 wire \u_adc_decim/comb2_r[3] ;
 wire \u_adc_decim/comb2_r[4] ;
 wire \u_adc_decim/comb2_r[5] ;
 wire \u_adc_decim/comb2_r[6] ;
 wire \u_adc_decim/comb2_r[7] ;
 wire \u_adc_decim/comb2_r[8] ;
 wire \u_adc_decim/comb2_r[9] ;
 wire \u_adc_decim/diff1_d[0] ;
 wire \u_adc_decim/diff1_d[10] ;
 wire \u_adc_decim/diff1_d[11] ;
 wire \u_adc_decim/diff1_d[12] ;
 wire \u_adc_decim/diff1_d[13] ;
 wire \u_adc_decim/diff1_d[14] ;
 wire \u_adc_decim/diff1_d[15] ;
 wire \u_adc_decim/diff1_d[16] ;
 wire \u_adc_decim/diff1_d[17] ;
 wire \u_adc_decim/diff1_d[18] ;
 wire \u_adc_decim/diff1_d[19] ;
 wire \u_adc_decim/diff1_d[1] ;
 wire \u_adc_decim/diff1_d[20] ;
 wire \u_adc_decim/diff1_d[21] ;
 wire \u_adc_decim/diff1_d[22] ;
 wire \u_adc_decim/diff1_d[23] ;
 wire \u_adc_decim/diff1_d[24] ;
 wire \u_adc_decim/diff1_d[2] ;
 wire \u_adc_decim/diff1_d[3] ;
 wire \u_adc_decim/diff1_d[4] ;
 wire \u_adc_decim/diff1_d[5] ;
 wire \u_adc_decim/diff1_d[6] ;
 wire \u_adc_decim/diff1_d[7] ;
 wire \u_adc_decim/diff1_d[8] ;
 wire \u_adc_decim/diff1_d[9] ;
 wire \u_adc_decim/diff2_d[0] ;
 wire \u_adc_decim/diff2_d[10] ;
 wire \u_adc_decim/diff2_d[11] ;
 wire \u_adc_decim/diff2_d[12] ;
 wire \u_adc_decim/diff2_d[13] ;
 wire \u_adc_decim/diff2_d[14] ;
 wire \u_adc_decim/diff2_d[15] ;
 wire \u_adc_decim/diff2_d[16] ;
 wire \u_adc_decim/diff2_d[17] ;
 wire \u_adc_decim/diff2_d[18] ;
 wire \u_adc_decim/diff2_d[19] ;
 wire \u_adc_decim/diff2_d[1] ;
 wire \u_adc_decim/diff2_d[20] ;
 wire \u_adc_decim/diff2_d[21] ;
 wire \u_adc_decim/diff2_d[22] ;
 wire \u_adc_decim/diff2_d[23] ;
 wire \u_adc_decim/diff2_d[24] ;
 wire \u_adc_decim/diff2_d[2] ;
 wire \u_adc_decim/diff2_d[3] ;
 wire \u_adc_decim/diff2_d[4] ;
 wire \u_adc_decim/diff2_d[5] ;
 wire \u_adc_decim/diff2_d[6] ;
 wire \u_adc_decim/diff2_d[7] ;
 wire \u_adc_decim/diff2_d[8] ;
 wire \u_adc_decim/diff2_d[9] ;
 wire \u_adc_decim/diff3_d[0] ;
 wire \u_adc_decim/diff3_d[10] ;
 wire \u_adc_decim/diff3_d[11] ;
 wire \u_adc_decim/diff3_d[12] ;
 wire \u_adc_decim/diff3_d[13] ;
 wire \u_adc_decim/diff3_d[14] ;
 wire \u_adc_decim/diff3_d[15] ;
 wire \u_adc_decim/diff3_d[16] ;
 wire \u_adc_decim/diff3_d[17] ;
 wire \u_adc_decim/diff3_d[18] ;
 wire \u_adc_decim/diff3_d[19] ;
 wire \u_adc_decim/diff3_d[1] ;
 wire \u_adc_decim/diff3_d[20] ;
 wire \u_adc_decim/diff3_d[21] ;
 wire \u_adc_decim/diff3_d[22] ;
 wire \u_adc_decim/diff3_d[23] ;
 wire \u_adc_decim/diff3_d[24] ;
 wire \u_adc_decim/diff3_d[2] ;
 wire \u_adc_decim/diff3_d[3] ;
 wire \u_adc_decim/diff3_d[4] ;
 wire \u_adc_decim/diff3_d[5] ;
 wire \u_adc_decim/diff3_d[6] ;
 wire \u_adc_decim/diff3_d[7] ;
 wire \u_adc_decim/diff3_d[8] ;
 wire \u_adc_decim/diff3_d[9] ;
 wire \u_adc_decim/int1[0] ;
 wire \u_adc_decim/int1[10] ;
 wire \u_adc_decim/int1[11] ;
 wire \u_adc_decim/int1[12] ;
 wire \u_adc_decim/int1[13] ;
 wire \u_adc_decim/int1[14] ;
 wire \u_adc_decim/int1[15] ;
 wire \u_adc_decim/int1[16] ;
 wire \u_adc_decim/int1[17] ;
 wire \u_adc_decim/int1[18] ;
 wire \u_adc_decim/int1[19] ;
 wire \u_adc_decim/int1[1] ;
 wire \u_adc_decim/int1[20] ;
 wire \u_adc_decim/int1[21] ;
 wire \u_adc_decim/int1[22] ;
 wire \u_adc_decim/int1[23] ;
 wire \u_adc_decim/int1[24] ;
 wire \u_adc_decim/int1[2] ;
 wire \u_adc_decim/int1[3] ;
 wire \u_adc_decim/int1[4] ;
 wire \u_adc_decim/int1[5] ;
 wire \u_adc_decim/int1[6] ;
 wire \u_adc_decim/int1[7] ;
 wire \u_adc_decim/int1[8] ;
 wire \u_adc_decim/int1[9] ;
 wire \u_adc_decim/int2[0] ;
 wire \u_adc_decim/int2[10] ;
 wire \u_adc_decim/int2[11] ;
 wire \u_adc_decim/int2[12] ;
 wire \u_adc_decim/int2[13] ;
 wire \u_adc_decim/int2[14] ;
 wire \u_adc_decim/int2[15] ;
 wire \u_adc_decim/int2[16] ;
 wire \u_adc_decim/int2[17] ;
 wire \u_adc_decim/int2[18] ;
 wire \u_adc_decim/int2[19] ;
 wire \u_adc_decim/int2[1] ;
 wire \u_adc_decim/int2[20] ;
 wire \u_adc_decim/int2[21] ;
 wire \u_adc_decim/int2[22] ;
 wire \u_adc_decim/int2[23] ;
 wire \u_adc_decim/int2[24] ;
 wire \u_adc_decim/int2[2] ;
 wire \u_adc_decim/int2[3] ;
 wire \u_adc_decim/int2[4] ;
 wire \u_adc_decim/int2[5] ;
 wire \u_adc_decim/int2[6] ;
 wire \u_adc_decim/int2[7] ;
 wire \u_adc_decim/int2[8] ;
 wire \u_adc_decim/int2[9] ;
 wire \u_adc_decim/int3[0] ;
 wire \u_adc_decim/int3[10] ;
 wire \u_adc_decim/int3[11] ;
 wire \u_adc_decim/int3[12] ;
 wire \u_adc_decim/int3[13] ;
 wire \u_adc_decim/int3[14] ;
 wire \u_adc_decim/int3[15] ;
 wire \u_adc_decim/int3[16] ;
 wire \u_adc_decim/int3[17] ;
 wire \u_adc_decim/int3[18] ;
 wire \u_adc_decim/int3[19] ;
 wire \u_adc_decim/int3[1] ;
 wire \u_adc_decim/int3[20] ;
 wire \u_adc_decim/int3[21] ;
 wire \u_adc_decim/int3[22] ;
 wire \u_adc_decim/int3[23] ;
 wire \u_adc_decim/int3[24] ;
 wire \u_adc_decim/int3[2] ;
 wire \u_adc_decim/int3[3] ;
 wire \u_adc_decim/int3[4] ;
 wire \u_adc_decim/int3[5] ;
 wire \u_adc_decim/int3[6] ;
 wire \u_adc_decim/int3[7] ;
 wire \u_adc_decim/int3[8] ;
 wire \u_adc_decim/int3[9] ;
 wire \u_adc_decim/osr_cnt[0] ;
 wire \u_adc_decim/osr_cnt[1] ;
 wire \u_adc_decim/osr_cnt[2] ;
 wire \u_adc_decim/osr_cnt[3] ;
 wire \u_adc_decim/osr_cnt[4] ;
 wire \u_adc_decim/osr_cnt[5] ;
 wire \u_adc_decim/osr_cnt[6] ;
 wire \u_adc_decim/osr_cnt[7] ;
 wire \u_adc_decim/strobe_d1 ;
 wire \u_adc_decim/strobe_d2 ;
 wire \u_dac_dsm/_000_ ;
 wire \u_dac_dsm/_001_ ;
 wire \u_dac_dsm/_002_ ;
 wire \u_dac_dsm/_003_ ;
 wire \u_dac_dsm/_004_ ;
 wire \u_dac_dsm/_005_ ;
 wire \u_dac_dsm/_006_ ;
 wire \u_dac_dsm/_007_ ;
 wire \u_dac_dsm/_008_ ;
 wire \u_dac_dsm/_009_ ;
 wire \u_dac_dsm/_010_ ;
 wire \u_dac_dsm/_011_ ;
 wire \u_dac_dsm/_012_ ;
 wire \u_dac_dsm/_013_ ;
 wire \u_dac_dsm/_014_ ;
 wire \u_dac_dsm/_015_ ;
 wire \u_dac_dsm/_016_ ;
 wire \u_dac_dsm/_017_ ;
 wire \u_dac_dsm/_018_ ;
 wire \u_dac_dsm/_019_ ;
 wire \u_dac_dsm/_020_ ;
 wire \u_dac_dsm/_021_ ;
 wire \u_dac_dsm/_022_ ;
 wire \u_dac_dsm/_023_ ;
 wire \u_dac_dsm/_024_ ;
 wire \u_dac_dsm/_025_ ;
 wire \u_dac_dsm/_026_ ;
 wire \u_dac_dsm/_027_ ;
 wire \u_dac_dsm/_028_ ;
 wire \u_dac_dsm/_029_ ;
 wire \u_dac_dsm/_030_ ;
 wire \u_dac_dsm/_031_ ;
 wire \u_dac_dsm/_032_ ;
 wire \u_dac_dsm/_033_ ;
 wire \u_dac_dsm/_034_ ;
 wire \u_dac_dsm/_035_ ;
 wire \u_dac_dsm/_036_ ;
 wire \u_dac_dsm/_037_ ;
 wire \u_dac_dsm/_038_ ;
 wire \u_dac_dsm/_039_ ;
 wire \u_dac_dsm/_040_ ;
 wire \u_dac_dsm/_041_ ;
 wire \u_dac_dsm/_042_ ;
 wire \u_dac_dsm/_043_ ;
 wire \u_dac_dsm/_044_ ;
 wire \u_dac_dsm/_045_ ;
 wire \u_dac_dsm/_046_ ;
 wire \u_dac_dsm/_047_ ;
 wire \u_dac_dsm/_048_ ;
 wire \u_dac_dsm/_049_ ;
 wire \u_dac_dsm/_050_ ;
 wire \u_dac_dsm/_051_ ;
 wire \u_dac_dsm/_052_ ;
 wire \u_dac_dsm/_053_ ;
 wire \u_dac_dsm/_054_ ;
 wire \u_dac_dsm/_055_ ;
 wire \u_dac_dsm/_056_ ;
 wire \u_dac_dsm/_057_ ;
 wire \u_dac_dsm/_058_ ;
 wire \u_dac_dsm/_059_ ;
 wire \u_dac_dsm/_060_ ;
 wire \u_dac_dsm/_061_ ;
 wire \u_dac_dsm/_062_ ;
 wire \u_dac_dsm/_063_ ;
 wire \u_dac_dsm/_064_ ;
 wire \u_dac_dsm/_065_ ;
 wire \u_dac_dsm/_066_ ;
 wire \u_dac_dsm/_067_ ;
 wire \u_dac_dsm/_068_ ;
 wire \u_dac_dsm/_069_ ;
 wire \u_dac_dsm/_070_ ;
 wire \u_dac_dsm/_071_ ;
 wire \u_dac_dsm/_072_ ;
 wire \u_dac_dsm/_073_ ;
 wire \u_dac_dsm/_074_ ;
 wire \u_dac_dsm/_075_ ;
 wire \u_dac_dsm/_076_ ;
 wire \u_dac_dsm/_077_ ;
 wire \u_dac_dsm/_078_ ;
 wire \u_dac_dsm/_079_ ;
 wire \u_dac_dsm/_080_ ;
 wire \u_dac_dsm/_081_ ;
 wire \u_dac_dsm/_082_ ;
 wire \u_dac_dsm/_083_ ;
 wire \u_dac_dsm/_084_ ;
 wire \u_dac_dsm/_085_ ;
 wire \u_dac_dsm/_086_ ;
 wire \u_dac_dsm/_087_ ;
 wire \u_dac_dsm/_088_ ;
 wire \u_dac_dsm/_089_ ;
 wire \u_dac_dsm/_090_ ;
 wire \u_dac_dsm/_091_ ;
 wire \u_dac_dsm/_092_ ;
 wire \u_dac_dsm/_093_ ;
 wire \u_dac_dsm/_094_ ;
 wire \u_dac_dsm/_095_ ;
 wire \u_dac_dsm/_096_ ;
 wire \u_dac_dsm/_097_ ;
 wire \u_dac_dsm/_098_ ;
 wire \u_dac_dsm/_099_ ;
 wire \u_dac_dsm/_100_ ;
 wire \u_dac_dsm/_101_ ;
 wire \u_dac_dsm/_102_ ;
 wire \u_dac_dsm/_103_ ;
 wire \u_dac_dsm/_104_ ;
 wire \u_dac_dsm/_105_ ;
 wire \u_dac_dsm/_106_ ;
 wire \u_dac_dsm/_107_ ;
 wire \u_dac_dsm/_108_ ;
 wire \u_dac_dsm/_109_ ;
 wire \u_dac_dsm/_110_ ;
 wire \u_dac_dsm/_111_ ;
 wire \u_dac_dsm/_112_ ;
 wire \u_dac_dsm/_113_ ;
 wire \u_dac_dsm/_114_ ;
 wire \u_dac_dsm/_115_ ;
 wire \u_dac_dsm/_116_ ;
 wire \u_dac_dsm/_117_ ;
 wire \u_dac_dsm/_118_ ;
 wire \u_dac_dsm/_119_ ;
 wire \u_dac_dsm/_120_ ;
 wire \u_dac_dsm/_121_ ;
 wire \u_dac_dsm/_122_ ;
 wire \u_dac_dsm/_123_ ;
 wire \u_dac_dsm/_124_ ;
 wire \u_dac_dsm/_125_ ;
 wire \u_dac_dsm/_126_ ;
 wire \u_dac_dsm/_127_ ;
 wire \u_dac_dsm/_128_ ;
 wire \u_dac_dsm/_129_ ;
 wire \u_dac_dsm/_130_ ;
 wire \u_dac_dsm/_131_ ;
 wire \u_dac_dsm/_132_ ;
 wire \u_dac_dsm/_133_ ;
 wire \u_dac_dsm/_134_ ;
 wire \u_dac_dsm/_135_ ;
 wire \u_dac_dsm/_136_ ;
 wire \u_dac_dsm/_137_ ;
 wire \u_dac_dsm/_138_ ;
 wire \u_dac_dsm/_139_ ;
 wire \u_dac_dsm/_140_ ;
 wire \u_dac_dsm/_141_ ;
 wire \u_dac_dsm/_142_ ;
 wire \u_dac_dsm/_143_ ;
 wire \u_dac_dsm/_144_ ;
 wire \u_dac_dsm/_145_ ;
 wire \u_dac_dsm/_146_ ;
 wire \u_dac_dsm/_147_ ;
 wire \u_dac_dsm/_148_ ;
 wire \u_dac_dsm/_149_ ;
 wire \u_dac_dsm/_150_ ;
 wire \u_dac_dsm/_151_ ;
 wire \u_dac_dsm/_152_ ;
 wire \u_dac_dsm/_153_ ;
 wire \u_dac_dsm/_154_ ;
 wire \u_dac_dsm/_155_ ;
 wire \u_dac_dsm/_156_ ;
 wire \u_dac_dsm/_157_ ;
 wire \u_dac_dsm/_158_ ;
 wire \u_dac_dsm/_159_ ;
 wire \u_dac_dsm/_160_ ;
 wire \u_dac_dsm/_161_ ;
 wire \u_dac_dsm/_162_ ;
 wire \u_dac_dsm/_163_ ;
 wire \u_dac_dsm/_164_ ;
 wire \u_dac_dsm/_165_ ;
 wire \u_dac_dsm/_166_ ;
 wire \u_dac_dsm/_167_ ;
 wire \u_dac_dsm/_168_ ;
 wire \u_dac_dsm/_169_ ;
 wire \u_dac_dsm/_170_ ;
 wire \u_dac_dsm/_171_ ;
 wire \u_dac_dsm/_172_ ;
 wire \u_dac_dsm/_173_ ;
 wire \u_dac_dsm/_174_ ;
 wire \u_dac_dsm/_175_ ;
 wire \u_dac_dsm/_176_ ;
 wire \u_dac_dsm/_177_ ;
 wire \u_dac_dsm/_178_ ;
 wire \u_dac_dsm/_179_ ;
 wire \u_dac_dsm/_180_ ;
 wire \u_dac_dsm/_181_ ;
 wire \u_dac_dsm/_182_ ;
 wire \u_dac_dsm/_183_ ;
 wire \u_dac_dsm/_184_ ;
 wire \u_dac_dsm/_185_ ;
 wire \u_dac_dsm/_186_ ;
 wire \u_dac_dsm/_187_ ;
 wire \u_dac_dsm/_188_ ;
 wire \u_dac_dsm/_189_ ;
 wire \u_dac_dsm/_190_ ;
 wire \u_dac_dsm/_191_ ;
 wire \u_dac_dsm/_192_ ;
 wire \u_dac_dsm/_193_ ;
 wire \u_dac_dsm/_194_ ;
 wire \u_dac_dsm/_195_ ;
 wire \u_dac_dsm/_196_ ;
 wire \u_dac_dsm/_197_ ;
 wire \u_dac_dsm/_198_ ;
 wire \u_dac_dsm/_199_ ;
 wire \u_dac_dsm/_200_ ;
 wire \u_dac_dsm/_201_ ;
 wire \u_dac_dsm/_202_ ;
 wire \u_dac_dsm/_203_ ;
 wire \u_dac_dsm/_204_ ;
 wire \u_dac_dsm/_205_ ;
 wire \u_dac_dsm/_206_ ;
 wire \u_dac_dsm/_207_ ;
 wire \u_dac_dsm/_208_ ;
 wire \u_dac_dsm/_209_ ;
 wire \u_dac_dsm/_210_ ;
 wire \u_dac_dsm/_211_ ;
 wire \u_dac_dsm/_212_ ;
 wire \u_dac_dsm/_213_ ;
 wire \u_dac_dsm/_214_ ;
 wire \u_dac_dsm/_215_ ;
 wire \u_dac_dsm/_216_ ;
 wire \u_dac_dsm/_217_ ;
 wire \u_dac_dsm/_218_ ;
 wire \u_dac_dsm/_219_ ;
 wire \u_dac_dsm/_220_ ;
 wire \u_dac_dsm/_221_ ;
 wire \u_dac_dsm/_222_ ;
 wire \u_dac_dsm/_223_ ;
 wire \u_dac_dsm/_224_ ;
 wire \u_dac_dsm/_225_ ;
 wire \u_dac_dsm/_226_ ;
 wire \u_dac_dsm/_227_ ;
 wire \u_dac_dsm/_228_ ;
 wire \u_dac_dsm/_229_ ;
 wire \u_dac_dsm/_230_ ;
 wire \u_dac_dsm/_231_ ;
 wire \u_dac_dsm/_232_ ;
 wire \u_dac_dsm/_233_ ;
 wire \u_dac_dsm/_234_ ;
 wire \u_dac_dsm/_235_ ;
 wire \u_dac_dsm/_236_ ;
 wire \u_dac_dsm/_237_ ;
 wire \u_dac_dsm/_238_ ;
 wire \u_dac_dsm/_239_ ;
 wire \u_dac_dsm/_240_ ;
 wire \u_dac_dsm/_241_ ;
 wire \u_dac_dsm/_242_ ;
 wire \u_dac_dsm/_243_ ;
 wire \u_dac_dsm/_244_ ;
 wire \u_dac_dsm/_245_ ;
 wire \u_dac_dsm/_246_ ;
 wire \u_dac_dsm/_247_ ;
 wire \u_dac_dsm/_248_ ;
 wire \u_dac_dsm/_249_ ;
 wire \u_dac_dsm/_250_ ;
 wire \u_dac_dsm/_251_ ;
 wire \u_dac_dsm/_252_ ;
 wire \u_dac_dsm/_253_ ;
 wire \u_dac_dsm/_254_ ;
 wire \u_dac_dsm/_255_ ;
 wire \u_dac_dsm/_256_ ;
 wire \u_dac_dsm/_257_ ;
 wire \u_dac_dsm/_258_ ;
 wire \u_dac_dsm/_259_ ;
 wire \u_dac_dsm/_260_ ;
 wire \u_dac_dsm/_261_ ;
 wire \u_dac_dsm/_262_ ;
 wire \u_dac_dsm/_263_ ;
 wire \u_dac_dsm/_264_ ;
 wire \u_dac_dsm/_265_ ;
 wire \u_dac_dsm/_266_ ;
 wire \u_dac_dsm/_267_ ;
 wire \u_dac_dsm/_268_ ;
 wire \u_dac_dsm/_269_ ;
 wire \u_dac_dsm/_270_ ;
 wire \u_dac_dsm/_271_ ;
 wire \u_dac_dsm/_272_ ;
 wire \u_dac_dsm/_273_ ;
 wire \u_dac_dsm/_274_ ;
 wire \u_dac_dsm/_275_ ;
 wire \u_dac_dsm/_276_ ;
 wire \u_dac_dsm/_277_ ;
 wire \u_dac_dsm/_278_ ;
 wire \u_dac_dsm/_279_ ;
 wire \u_dac_dsm/_280_ ;
 wire \u_dac_dsm/_281_ ;
 wire \u_dac_dsm/_282_ ;
 wire \u_dac_dsm/_283_ ;
 wire \u_dac_dsm/_284_ ;
 wire \u_dac_dsm/_285_ ;
 wire \u_dac_dsm/_286_ ;
 wire \u_dac_dsm/_287_ ;
 wire \u_dac_dsm/_288_ ;
 wire \u_dac_dsm/_289_ ;
 wire \u_dac_dsm/_290_ ;
 wire \u_dac_dsm/_291_ ;
 wire \u_dac_dsm/_292_ ;
 wire \u_dac_dsm/_293_ ;
 wire \u_dac_dsm/_294_ ;
 wire \u_dac_dsm/_295_ ;
 wire \u_dac_dsm/_296_ ;
 wire \u_dac_dsm/_297_ ;
 wire \u_dac_dsm/_298_ ;
 wire \u_dac_dsm/_299_ ;
 wire \u_dac_dsm/_300_ ;
 wire \u_dac_dsm/_301_ ;
 wire \u_dac_dsm/_302_ ;
 wire \u_dac_dsm/_303_ ;
 wire \u_dac_dsm/_304_ ;
 wire \u_dac_dsm/_305_ ;
 wire \u_dac_dsm/_306_ ;
 wire \u_dac_dsm/_307_ ;
 wire \u_dac_dsm/_308_ ;
 wire \u_dac_dsm/_309_ ;
 wire \u_dac_dsm/_310_ ;
 wire \u_dac_dsm/_311_ ;
 wire \u_dac_dsm/_312_ ;
 wire \u_dac_dsm/_313_ ;
 wire \u_dac_dsm/_314_ ;
 wire \u_dac_dsm/_315_ ;
 wire \u_dac_dsm/_316_ ;
 wire \u_dac_dsm/_317_ ;
 wire \u_dac_dsm/_318_ ;
 wire \u_dac_dsm/_319_ ;
 wire \u_dac_dsm/_320_ ;
 wire \u_dac_dsm/_321_ ;
 wire \u_dac_dsm/_322_ ;
 wire \u_dac_dsm/_323_ ;
 wire \u_dac_dsm/_324_ ;
 wire \u_dac_dsm/_325_ ;
 wire \u_dac_dsm/_326_ ;
 wire \u_dac_dsm/_327_ ;
 wire \u_dac_dsm/_328_ ;
 wire \u_dac_dsm/_329_ ;
 wire \u_dac_dsm/_330_ ;
 wire \u_dac_dsm/_331_ ;
 wire \u_dac_dsm/_332_ ;
 wire \u_dac_dsm/_333_ ;
 wire \u_dac_dsm/_334_ ;
 wire \u_dac_dsm/_335_ ;
 wire \u_dac_dsm/_336_ ;
 wire \u_dac_dsm/_337_ ;
 wire \u_dac_dsm/_338_ ;
 wire \u_dac_dsm/_339_ ;
 wire \u_dac_dsm/_340_ ;
 wire \u_dac_dsm/_341_ ;
 wire \u_dac_dsm/_342_ ;
 wire \u_dac_dsm/_343_ ;
 wire \u_dac_dsm/_344_ ;
 wire \u_dac_dsm/_345_ ;
 wire \u_dac_dsm/_346_ ;
 wire \u_dac_dsm/_347_ ;
 wire \u_dac_dsm/_348_ ;
 wire \u_dac_dsm/_349_ ;
 wire \u_dac_dsm/_350_ ;
 wire \u_dac_dsm/_351_ ;
 wire \u_dac_dsm/_352_ ;
 wire \u_dac_dsm/_353_ ;
 wire \u_dac_dsm/_354_ ;
 wire \u_dac_dsm/_355_ ;
 wire \u_dac_dsm/_356_ ;
 wire \u_dac_dsm/_357_ ;
 wire \u_dac_dsm/_358_ ;
 wire \u_dac_dsm/_359_ ;
 wire \u_dac_dsm/_360_ ;
 wire \u_dac_dsm/_361_ ;
 wire \u_dac_dsm/_362_ ;
 wire \u_dac_dsm/_363_ ;
 wire \u_dac_dsm/_364_ ;
 wire \u_dac_dsm/_365_ ;
 wire \u_dac_dsm/e1[0] ;
 wire \u_dac_dsm/e1[10] ;
 wire \u_dac_dsm/e1[11] ;
 wire \u_dac_dsm/e1[12] ;
 wire \u_dac_dsm/e1[13] ;
 wire \u_dac_dsm/e1[14] ;
 wire \u_dac_dsm/e1[15] ;
 wire \u_dac_dsm/e1[16] ;
 wire \u_dac_dsm/e1[17] ;
 wire \u_dac_dsm/e1[18] ;
 wire \u_dac_dsm/e1[19] ;
 wire \u_dac_dsm/e1[1] ;
 wire \u_dac_dsm/e1[2] ;
 wire \u_dac_dsm/e1[3] ;
 wire \u_dac_dsm/e1[4] ;
 wire \u_dac_dsm/e1[5] ;
 wire \u_dac_dsm/e1[6] ;
 wire \u_dac_dsm/e1[7] ;
 wire \u_dac_dsm/e1[8] ;
 wire \u_dac_dsm/e1[9] ;
 wire \u_dac_dsm/e2[0] ;
 wire \u_dac_dsm/e2[10] ;
 wire \u_dac_dsm/e2[11] ;
 wire \u_dac_dsm/e2[12] ;
 wire \u_dac_dsm/e2[13] ;
 wire \u_dac_dsm/e2[14] ;
 wire \u_dac_dsm/e2[15] ;
 wire \u_dac_dsm/e2[16] ;
 wire \u_dac_dsm/e2[17] ;
 wire \u_dac_dsm/e2[18] ;
 wire \u_dac_dsm/e2[19] ;
 wire \u_dac_dsm/e2[1] ;
 wire \u_dac_dsm/e2[2] ;
 wire \u_dac_dsm/e2[3] ;
 wire \u_dac_dsm/e2[4] ;
 wire \u_dac_dsm/e2[5] ;
 wire \u_dac_dsm/e2[6] ;
 wire \u_dac_dsm/e2[7] ;
 wire \u_dac_dsm/e2[8] ;
 wire \u_dac_dsm/e2[9] ;
 wire \u_dac_dsm/x_in_r[0] ;
 wire \u_dac_dsm/x_in_r[10] ;
 wire \u_dac_dsm/x_in_r[11] ;
 wire \u_dac_dsm/x_in_r[12] ;
 wire \u_dac_dsm/x_in_r[13] ;
 wire \u_dac_dsm/x_in_r[14] ;
 wire \u_dac_dsm/x_in_r[15] ;
 wire \u_dac_dsm/x_in_r[16] ;
 wire \u_dac_dsm/x_in_r[1] ;
 wire \u_dac_dsm/x_in_r[2] ;
 wire \u_dac_dsm/x_in_r[3] ;
 wire \u_dac_dsm/x_in_r[4] ;
 wire \u_dac_dsm/x_in_r[5] ;
 wire \u_dac_dsm/x_in_r[6] ;
 wire \u_dac_dsm/x_in_r[7] ;
 wire \u_dac_dsm/x_in_r[8] ;
 wire \u_dac_dsm/x_in_r[9] ;
 wire \u_adc_decim/net193 ;
 wire \u_adc_decim/net245 ;
 wire clknet_4_5_0_clk;
 wire clknet_0_clk;
 wire net250;
 wire \u_adc_decim/net230 ;
 wire \u_adc_decim/net181 ;
 wire \u_adc_decim/net176 ;
 wire \u_adc_decim/net134 ;
 wire net10;
 wire \u_dac_dsm/net11 ;
 wire \u_dac_dsm/net12 ;
 wire \u_adc_decim/net13 ;
 wire \u_adc_decim/net14 ;
 wire \u_adc_decim/net135 ;
 wire \u_adc_decim/net136 ;
 wire \u_adc_decim/net137 ;
 wire \u_adc_decim/net138 ;
 wire \u_adc_decim/net139 ;
 wire \u_adc_decim/net140 ;
 wire \u_adc_decim/net141 ;
 wire \u_adc_decim/net159 ;
 wire \u_adc_decim/net142 ;
 wire \u_adc_decim/net143 ;
 wire \u_adc_decim/net144 ;
 wire \u_adc_decim/net145 ;
 wire \u_adc_decim/net146 ;
 wire \u_adc_decim/net147 ;
 wire \u_adc_decim/net148 ;
 wire \u_adc_decim/net149 ;
 wire \u_adc_decim/net150 ;
 wire \u_adc_decim/net151 ;
 wire \u_adc_decim/net157 ;
 wire \u_adc_decim/net155 ;
 wire \u_adc_decim/net152 ;
 wire \u_adc_decim/net153 ;
 wire \u_adc_decim/net154 ;
 wire \u_adc_decim/net156 ;
 wire \u_adc_decim/net158 ;
 wire \u_adc_decim/net160 ;
 wire \u_adc_decim/net161 ;
 wire \u_adc_decim/net162 ;
 wire \u_adc_decim/net163 ;
 wire \u_adc_decim/net164 ;
 wire \u_adc_decim/net165 ;
 wire \u_adc_decim/net166 ;
 wire \u_adc_decim/net167 ;
 wire \u_adc_decim/net168 ;
 wire \u_adc_decim/net169 ;
 wire \u_adc_decim/net170 ;
 wire \u_adc_decim/net171 ;
 wire \u_adc_decim/net172 ;
 wire \u_adc_decim/net173 ;
 wire \u_adc_decim/net174 ;
 wire \u_adc_decim/net175 ;
 wire \u_adc_decim/net177 ;
 wire \u_adc_decim/net178 ;
 wire \u_adc_decim/net179 ;
 wire \u_adc_decim/net180 ;
 wire \u_adc_decim/net182 ;
 wire \u_adc_decim/net183 ;
 wire \u_adc_decim/net223 ;
 wire \u_adc_decim/net209 ;
 wire \u_adc_decim/net184 ;
 wire \u_adc_decim/net185 ;
 wire \u_adc_decim/net186 ;
 wire \u_adc_decim/net187 ;
 wire \u_adc_decim/net201 ;
 wire \u_adc_decim/net195 ;
 wire \u_adc_decim/net188 ;
 wire \u_adc_decim/net191 ;
 wire \u_adc_decim/net189 ;
 wire \u_adc_decim/net190 ;
 wire \u_adc_decim/net192 ;
 wire \u_adc_decim/net194 ;
 wire \u_adc_decim/net199 ;
 wire \u_adc_decim/net196 ;
 wire \u_adc_decim/net198 ;
 wire \u_adc_decim/net197 ;
 wire \u_adc_decim/net200 ;
 wire \u_adc_decim/net202 ;
 wire \u_adc_decim/net203 ;
 wire \u_adc_decim/net204 ;
 wire \u_adc_decim/net205 ;
 wire \u_adc_decim/net206 ;
 wire \u_adc_decim/net207 ;
 wire \u_adc_decim/net208 ;
 wire \u_adc_decim/net210 ;
 wire \u_adc_decim/net211 ;
 wire \u_adc_decim/net212 ;
 wire \u_adc_decim/net213 ;
 wire \u_adc_decim/net214 ;
 wire \u_adc_decim/net215 ;
 wire \u_adc_decim/net216 ;
 wire \u_adc_decim/net217 ;
 wire \u_adc_decim/net218 ;
 wire \u_adc_decim/net219 ;
 wire \u_adc_decim/net220 ;
 wire \u_adc_decim/net221 ;
 wire \u_adc_decim/net222 ;
 wire \u_adc_decim/net224 ;
 wire \u_adc_decim/net225 ;
 wire \u_adc_decim/net226 ;
 wire \u_adc_decim/net227 ;
 wire \u_adc_decim/net228 ;
 wire \u_adc_decim/net229 ;
 wire \u_adc_decim/net231 ;
 wire \u_adc_decim/net249 ;
 wire \u_adc_decim/net248 ;
 wire \u_adc_decim/net232 ;
 wire \u_adc_decim/net233 ;
 wire \u_adc_decim/net234 ;
 wire \u_adc_decim/net235 ;
 wire \u_adc_decim/net236 ;
 wire \u_adc_decim/net237 ;
 wire \u_adc_decim/net238 ;
 wire \u_adc_decim/net239 ;
 wire \u_adc_decim/net240 ;
 wire \u_adc_decim/net247 ;
 wire \u_adc_decim/net241 ;
 wire \u_adc_decim/net242 ;
 wire \u_adc_decim/net243 ;
 wire \u_adc_decim/net244 ;
 wire \u_adc_decim/net246 ;
 wire clknet_4_2_0_clk;
 wire clknet_4_1_0_clk;
 wire clknet_4_0_0_clk;
 wire clknet_4_4_0_clk;
 wire clknet_4_3_0_clk;
 wire net251;
 wire clknet_4_6_0_clk;
 wire clknet_4_7_0_clk;
 wire clknet_4_8_0_clk;
 wire clknet_4_9_0_clk;
 wire clknet_4_10_0_clk;
 wire clknet_4_11_0_clk;
 wire clknet_4_12_0_clk;
 wire clknet_4_13_0_clk;
 wire clknet_4_14_0_clk;
 wire clknet_4_15_0_clk;
 wire clknet_5_0__leaf_clk;
 wire clknet_5_1__leaf_clk;
 wire clknet_5_2__leaf_clk;
 wire clknet_5_3__leaf_clk;
 wire clknet_5_4__leaf_clk;
 wire clknet_5_5__leaf_clk;
 wire clknet_5_6__leaf_clk;
 wire clknet_5_7__leaf_clk;
 wire clknet_5_8__leaf_clk;
 wire clknet_5_9__leaf_clk;
 wire clknet_5_10__leaf_clk;
 wire clknet_5_11__leaf_clk;
 wire clknet_5_12__leaf_clk;
 wire clknet_5_13__leaf_clk;
 wire clknet_5_14__leaf_clk;
 wire clknet_5_15__leaf_clk;
 wire clknet_5_16__leaf_clk;
 wire clknet_5_17__leaf_clk;
 wire clknet_5_18__leaf_clk;
 wire clknet_5_19__leaf_clk;
 wire clknet_5_20__leaf_clk;
 wire clknet_5_21__leaf_clk;
 wire clknet_5_22__leaf_clk;
 wire clknet_5_23__leaf_clk;
 wire clknet_5_24__leaf_clk;
 wire clknet_5_25__leaf_clk;
 wire clknet_5_26__leaf_clk;
 wire clknet_5_27__leaf_clk;
 wire clknet_5_28__leaf_clk;
 wire clknet_5_29__leaf_clk;
 wire clknet_5_30__leaf_clk;
 wire clknet_5_31__leaf_clk;
 wire net252;
 wire \u_adc_decim/net253 ;
 wire \u_adc_decim/net254 ;
 wire \u_adc_decim/net262 ;
 wire \u_adc_decim/net263 ;
 wire \u_adc_decim/net264 ;
 wire \u_adc_decim/net265 ;
 wire \u_adc_decim/net269 ;
 wire \u_adc_decim/net270 ;
 wire \u_adc_decim/net271 ;
 wire \u_adc_decim/net272 ;
 wire \u_adc_decim/net273 ;
 wire \u_adc_decim/net274 ;
 wire \u_adc_decim/net275 ;
 wire \u_adc_decim/net276 ;
 wire \u_adc_decim/net277 ;
 wire \u_adc_decim/net278 ;
 wire \u_adc_decim/net279 ;
 wire \u_adc_decim/net284 ;

 sky130_fd_sc_hd__fill_2 FILLER_0_11 ();
 sky130_fd_sc_hd__fill_4 FILLER_0_113 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_148 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_156 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_158 ();
 sky130_fd_sc_hd__fill_4 FILLER_0_16 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_165 ();
 sky130_fd_sc_hd__fill_8 FILLER_0_172 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_181 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_188 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_20 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_202 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_204 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_211 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_22 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_239 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_261 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_271 ();
 sky130_fd_sc_hd__fill_8 FILLER_0_3 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_308 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_31 ();
 sky130_fd_sc_hd__fill_4 FILLER_0_356 ();
 sky130_fd_sc_hd__fill_4 FILLER_0_391 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_395 ();
 sky130_fd_sc_hd__fill_8 FILLER_0_400 ();
 sky130_fd_sc_hd__fill_4 FILLER_0_408 ();
 sky130_fd_sc_hd__fill_4 FILLER_0_61 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_65 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_86 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_95 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_97 ();
 sky130_fd_sc_hd__fill_2 FILLER_10_158 ();
 sky130_fd_sc_hd__fill_2 FILLER_10_199 ();
 sky130_fd_sc_hd__fill_2 FILLER_10_3 ();
 sky130_fd_sc_hd__fill_2 FILLER_10_317 ();
 sky130_fd_sc_hd__fill_1 FILLER_10_338 ();
 sky130_fd_sc_hd__fill_2 FILLER_10_343 ();
 sky130_fd_sc_hd__fill_2 FILLER_10_354 ();
 sky130_fd_sc_hd__fill_1 FILLER_10_356 ();
 sky130_fd_sc_hd__fill_2 FILLER_10_381 ();
 sky130_fd_sc_hd__fill_1 FILLER_10_391 ();
 sky130_fd_sc_hd__fill_2 FILLER_10_81 ();
 sky130_fd_sc_hd__fill_2 FILLER_10_97 ();
 sky130_fd_sc_hd__fill_1 FILLER_11_193 ();
 sky130_fd_sc_hd__fill_1 FILLER_11_24 ();
 sky130_fd_sc_hd__fill_1 FILLER_11_293 ();
 sky130_fd_sc_hd__fill_1 FILLER_11_3 ();
 sky130_fd_sc_hd__fill_1 FILLER_11_305 ();
 sky130_fd_sc_hd__fill_2 FILLER_11_309 ();
 sky130_fd_sc_hd__fill_1 FILLER_11_311 ();
 sky130_fd_sc_hd__fill_2 FILLER_11_358 ();
 sky130_fd_sc_hd__fill_4 FILLER_11_367 ();
 sky130_fd_sc_hd__fill_2 FILLER_11_371 ();
 sky130_fd_sc_hd__fill_4 FILLER_11_380 ();
 sky130_fd_sc_hd__fill_2 FILLER_11_390 ();
 sky130_fd_sc_hd__fill_4 FILLER_11_406 ();
 sky130_fd_sc_hd__fill_2 FILLER_11_410 ();
 sky130_fd_sc_hd__fill_1 FILLER_11_61 ();
 sky130_fd_sc_hd__fill_1 FILLER_11_72 ();
 sky130_fd_sc_hd__fill_1 FILLER_11_76 ();
 sky130_fd_sc_hd__fill_1 FILLER_12_194 ();
 sky130_fd_sc_hd__fill_2 FILLER_12_198 ();
 sky130_fd_sc_hd__fill_1 FILLER_12_231 ();
 sky130_fd_sc_hd__fill_2 FILLER_12_248 ();
 sky130_fd_sc_hd__fill_1 FILLER_12_311 ();
 sky130_fd_sc_hd__fill_1 FILLER_12_318 ();
 sky130_fd_sc_hd__fill_2 FILLER_12_349 ();
 sky130_fd_sc_hd__fill_8 FILLER_12_382 ();
 sky130_fd_sc_hd__fill_1 FILLER_12_391 ();
 sky130_fd_sc_hd__fill_1 FILLER_12_411 ();
 sky130_fd_sc_hd__fill_2 FILLER_12_81 ();
 sky130_fd_sc_hd__fill_2 FILLER_12_97 ();
 sky130_fd_sc_hd__fill_1 FILLER_13_119 ();
 sky130_fd_sc_hd__fill_2 FILLER_13_127 ();
 sky130_fd_sc_hd__fill_1 FILLER_13_14 ();
 sky130_fd_sc_hd__fill_2 FILLER_13_152 ();
 sky130_fd_sc_hd__fill_4 FILLER_13_287 ();
 sky130_fd_sc_hd__fill_2 FILLER_13_298 ();
 sky130_fd_sc_hd__fill_4 FILLER_13_3 ();
 sky130_fd_sc_hd__fill_4 FILLER_13_324 ();
 sky130_fd_sc_hd__fill_2 FILLER_13_328 ();
 sky130_fd_sc_hd__fill_8 FILLER_13_350 ();
 sky130_fd_sc_hd__fill_2 FILLER_13_358 ();
 sky130_fd_sc_hd__fill_1 FILLER_13_361 ();
 sky130_fd_sc_hd__fill_2 FILLER_13_38 ();
 sky130_fd_sc_hd__fill_1 FILLER_13_382 ();
 sky130_fd_sc_hd__fill_2 FILLER_13_392 ();
 sky130_fd_sc_hd__fill_4 FILLER_13_401 ();
 sky130_fd_sc_hd__fill_1 FILLER_13_48 ();
 sky130_fd_sc_hd__fill_2 FILLER_14_160 ();
 sky130_fd_sc_hd__fill_2 FILLER_14_173 ();
 sky130_fd_sc_hd__fill_1 FILLER_14_175 ();
 sky130_fd_sc_hd__fill_4 FILLER_14_243 ();
 sky130_fd_sc_hd__fill_2 FILLER_14_289 ();
 sky130_fd_sc_hd__fill_2 FILLER_14_319 ();
 sky130_fd_sc_hd__fill_2 FILLER_14_328 ();
 sky130_fd_sc_hd__fill_2 FILLER_14_360 ();
 sky130_fd_sc_hd__fill_1 FILLER_14_403 ();
 sky130_fd_sc_hd__fill_1 FILLER_14_411 ();
 sky130_fd_sc_hd__fill_1 FILLER_14_96 ();
 sky130_fd_sc_hd__fill_2 FILLER_15_10 ();
 sky130_fd_sc_hd__fill_2 FILLER_15_105 ();
 sky130_fd_sc_hd__fill_1 FILLER_15_113 ();
 sky130_fd_sc_hd__fill_2 FILLER_15_168 ();
 sky130_fd_sc_hd__fill_1 FILLER_15_173 ();
 sky130_fd_sc_hd__fill_2 FILLER_15_178 ();
 sky130_fd_sc_hd__fill_1 FILLER_15_184 ();
 sky130_fd_sc_hd__fill_1 FILLER_15_232 ();
 sky130_fd_sc_hd__fill_2 FILLER_15_252 ();
 sky130_fd_sc_hd__fill_1 FILLER_15_254 ();
 sky130_fd_sc_hd__fill_2 FILLER_15_275 ();
 sky130_fd_sc_hd__fill_2 FILLER_15_297 ();
 sky130_fd_sc_hd__fill_1 FILLER_15_299 ();
 sky130_fd_sc_hd__fill_2 FILLER_15_317 ();
 sky130_fd_sc_hd__fill_2 FILLER_15_325 ();
 sky130_fd_sc_hd__fill_1 FILLER_15_327 ();
 sky130_fd_sc_hd__fill_2 FILLER_15_337 ();
 sky130_fd_sc_hd__fill_1 FILLER_15_347 ();
 sky130_fd_sc_hd__fill_4 FILLER_15_365 ();
 sky130_fd_sc_hd__fill_2 FILLER_15_369 ();
 sky130_fd_sc_hd__fill_2 FILLER_15_44 ();
 sky130_fd_sc_hd__fill_1 FILLER_15_74 ();
 sky130_fd_sc_hd__fill_1 FILLER_16_129 ();
 sky130_fd_sc_hd__fill_1 FILLER_16_157 ();
 sky130_fd_sc_hd__fill_1 FILLER_16_218 ();
 sky130_fd_sc_hd__fill_4 FILLER_16_231 ();
 sky130_fd_sc_hd__fill_2 FILLER_16_235 ();
 sky130_fd_sc_hd__fill_2 FILLER_16_244 ();
 sky130_fd_sc_hd__fill_1 FILLER_16_246 ();
 sky130_fd_sc_hd__fill_1 FILLER_16_258 ();
 sky130_fd_sc_hd__fill_2 FILLER_16_268 ();
 sky130_fd_sc_hd__fill_2 FILLER_16_295 ();
 sky130_fd_sc_hd__fill_1 FILLER_16_3 ();
 sky130_fd_sc_hd__fill_1 FILLER_16_325 ();
 sky130_fd_sc_hd__fill_4 FILLER_16_354 ();
 sky130_fd_sc_hd__fill_2 FILLER_16_388 ();
 sky130_fd_sc_hd__fill_4 FILLER_16_408 ();
 sky130_fd_sc_hd__fill_1 FILLER_16_58 ();
 sky130_fd_sc_hd__fill_1 FILLER_16_65 ();
 sky130_fd_sc_hd__fill_1 FILLER_16_73 ();
 sky130_fd_sc_hd__fill_2 FILLER_16_81 ();
 sky130_fd_sc_hd__fill_1 FILLER_17_111 ();
 sky130_fd_sc_hd__fill_1 FILLER_17_119 ();
 sky130_fd_sc_hd__fill_2 FILLER_17_153 ();
 sky130_fd_sc_hd__fill_1 FILLER_17_175 ();
 sky130_fd_sc_hd__fill_4 FILLER_17_188 ();
 sky130_fd_sc_hd__fill_1 FILLER_17_224 ();
 sky130_fd_sc_hd__fill_2 FILLER_17_23 ();
 sky130_fd_sc_hd__fill_1 FILLER_17_232 ();
 sky130_fd_sc_hd__fill_1 FILLER_17_290 ();
 sky130_fd_sc_hd__fill_4 FILLER_17_385 ();
 sky130_fd_sc_hd__fill_2 FILLER_17_409 ();
 sky130_fd_sc_hd__fill_1 FILLER_17_411 ();
 sky130_fd_sc_hd__fill_1 FILLER_17_61 ();
 sky130_fd_sc_hd__fill_1 FILLER_18_101 ();
 sky130_fd_sc_hd__fill_2 FILLER_18_164 ();
 sky130_fd_sc_hd__fill_2 FILLER_18_173 ();
 sky130_fd_sc_hd__fill_1 FILLER_18_211 ();
 sky130_fd_sc_hd__fill_2 FILLER_18_230 ();
 sky130_fd_sc_hd__fill_1 FILLER_18_263 ();
 sky130_fd_sc_hd__fill_2 FILLER_18_268 ();
 sky130_fd_sc_hd__fill_1 FILLER_18_297 ();
 sky130_fd_sc_hd__fill_2 FILLER_18_3 ();
 sky130_fd_sc_hd__fill_2 FILLER_18_346 ();
 sky130_fd_sc_hd__fill_2 FILLER_18_388 ();
 sky130_fd_sc_hd__fill_2 FILLER_18_394 ();
 sky130_fd_sc_hd__fill_1 FILLER_18_396 ();
 sky130_fd_sc_hd__fill_2 FILLER_18_40 ();
 sky130_fd_sc_hd__fill_8 FILLER_18_403 ();
 sky130_fd_sc_hd__fill_1 FILLER_18_411 ();
 sky130_fd_sc_hd__fill_1 FILLER_18_5 ();
 sky130_fd_sc_hd__fill_1 FILLER_19_111 ();
 sky130_fd_sc_hd__fill_2 FILLER_19_118 ();
 sky130_fd_sc_hd__fill_1 FILLER_19_134 ();
 sky130_fd_sc_hd__fill_1 FILLER_19_147 ();
 sky130_fd_sc_hd__fill_1 FILLER_19_179 ();
 sky130_fd_sc_hd__fill_1 FILLER_19_207 ();
 sky130_fd_sc_hd__fill_1 FILLER_19_228 ();
 sky130_fd_sc_hd__fill_1 FILLER_19_235 ();
 sky130_fd_sc_hd__fill_2 FILLER_19_259 ();
 sky130_fd_sc_hd__fill_1 FILLER_19_261 ();
 sky130_fd_sc_hd__fill_2 FILLER_19_291 ();
 sky130_fd_sc_hd__fill_1 FILLER_19_299 ();
 sky130_fd_sc_hd__fill_2 FILLER_19_355 ();
 sky130_fd_sc_hd__fill_4 FILLER_19_365 ();
 sky130_fd_sc_hd__fill_2 FILLER_19_369 ();
 sky130_fd_sc_hd__fill_2 FILLER_19_39 ();
 sky130_fd_sc_hd__fill_1 FILLER_19_398 ();
 sky130_fd_sc_hd__fill_2 FILLER_19_409 ();
 sky130_fd_sc_hd__fill_1 FILLER_19_41 ();
 sky130_fd_sc_hd__fill_1 FILLER_19_411 ();
 sky130_fd_sc_hd__fill_4 FILLER_1_105 ();
 sky130_fd_sc_hd__fill_1 FILLER_1_109 ();
 sky130_fd_sc_hd__fill_1 FILLER_1_119 ();
 sky130_fd_sc_hd__fill_1 FILLER_1_121 ();
 sky130_fd_sc_hd__fill_2 FILLER_1_128 ();
 sky130_fd_sc_hd__fill_4 FILLER_1_137 ();
 sky130_fd_sc_hd__fill_2 FILLER_1_141 ();
 sky130_fd_sc_hd__fill_2 FILLER_1_181 ();
 sky130_fd_sc_hd__fill_1 FILLER_1_194 ();
 sky130_fd_sc_hd__fill_4 FILLER_1_209 ();
 sky130_fd_sc_hd__fill_1 FILLER_1_252 ();
 sky130_fd_sc_hd__fill_2 FILLER_1_28 ();
 sky130_fd_sc_hd__fill_2 FILLER_1_287 ();
 sky130_fd_sc_hd__fill_1 FILLER_1_299 ();
 sky130_fd_sc_hd__fill_4 FILLER_1_3 ();
 sky130_fd_sc_hd__fill_2 FILLER_1_322 ();
 sky130_fd_sc_hd__fill_4 FILLER_1_356 ();
 sky130_fd_sc_hd__fill_4 FILLER_1_381 ();
 sky130_fd_sc_hd__fill_1 FILLER_1_385 ();
 sky130_fd_sc_hd__fill_4 FILLER_1_406 ();
 sky130_fd_sc_hd__fill_2 FILLER_1_410 ();
 sky130_fd_sc_hd__fill_2 FILLER_1_58 ();
 sky130_fd_sc_hd__fill_1 FILLER_1_7 ();
 sky130_fd_sc_hd__fill_1 FILLER_1_75 ();
 sky130_fd_sc_hd__fill_2 FILLER_20_122 ();
 sky130_fd_sc_hd__fill_2 FILLER_20_133 ();
 sky130_fd_sc_hd__fill_1 FILLER_20_205 ();
 sky130_fd_sc_hd__fill_2 FILLER_20_271 ();
 sky130_fd_sc_hd__fill_1 FILLER_20_277 ();
 sky130_fd_sc_hd__fill_1 FILLER_20_29 ();
 sky130_fd_sc_hd__fill_2 FILLER_20_328 ();
 sky130_fd_sc_hd__fill_4 FILLER_20_360 ();
 sky130_fd_sc_hd__fill_2 FILLER_20_364 ();
 sky130_fd_sc_hd__fill_1 FILLER_20_366 ();
 sky130_fd_sc_hd__fill_1 FILLER_20_396 ();
 sky130_fd_sc_hd__fill_4 FILLER_20_408 ();
 sky130_fd_sc_hd__fill_1 FILLER_21_121 ();
 sky130_fd_sc_hd__fill_2 FILLER_21_13 ();
 sky130_fd_sc_hd__fill_1 FILLER_21_15 ();
 sky130_fd_sc_hd__fill_1 FILLER_21_219 ();
 sky130_fd_sc_hd__fill_2 FILLER_21_264 ();
 sky130_fd_sc_hd__fill_1 FILLER_21_266 ();
 sky130_fd_sc_hd__fill_2 FILLER_21_305 ();
 sky130_fd_sc_hd__fill_2 FILLER_21_319 ();
 sky130_fd_sc_hd__fill_2 FILLER_21_328 ();
 sky130_fd_sc_hd__fill_1 FILLER_21_330 ();
 sky130_fd_sc_hd__fill_2 FILLER_21_341 ();
 sky130_fd_sc_hd__fill_4 FILLER_21_388 ();
 sky130_fd_sc_hd__fill_2 FILLER_21_392 ();
 sky130_fd_sc_hd__fill_1 FILLER_21_394 ();
 sky130_fd_sc_hd__fill_1 FILLER_21_52 ();
 sky130_fd_sc_hd__fill_1 FILLER_21_61 ();
 sky130_fd_sc_hd__fill_2 FILLER_22_125 ();
 sky130_fd_sc_hd__fill_1 FILLER_22_159 ();
 sky130_fd_sc_hd__fill_2 FILLER_22_211 ();
 sky130_fd_sc_hd__fill_1 FILLER_22_240 ();
 sky130_fd_sc_hd__fill_1 FILLER_22_251 ();
 sky130_fd_sc_hd__fill_2 FILLER_22_268 ();
 sky130_fd_sc_hd__fill_1 FILLER_22_271 ();
 sky130_fd_sc_hd__fill_1 FILLER_22_285 ();
 sky130_fd_sc_hd__fill_1 FILLER_22_31 ();
 sky130_fd_sc_hd__fill_1 FILLER_22_329 ();
 sky130_fd_sc_hd__fill_2 FILLER_22_335 ();
 sky130_fd_sc_hd__fill_2 FILLER_22_345 ();
 sky130_fd_sc_hd__fill_2 FILLER_22_384 ();
 sky130_fd_sc_hd__fill_1 FILLER_22_411 ();
 sky130_fd_sc_hd__fill_1 FILLER_22_49 ();
 sky130_fd_sc_hd__fill_1 FILLER_22_79 ();
 sky130_fd_sc_hd__fill_1 FILLER_22_86 ();
 sky130_fd_sc_hd__fill_2 FILLER_23_146 ();
 sky130_fd_sc_hd__fill_1 FILLER_23_148 ();
 sky130_fd_sc_hd__fill_2 FILLER_23_152 ();
 sky130_fd_sc_hd__fill_4 FILLER_23_185 ();
 sky130_fd_sc_hd__fill_2 FILLER_23_189 ();
 sky130_fd_sc_hd__fill_1 FILLER_23_23 ();
 sky130_fd_sc_hd__fill_1 FILLER_23_244 ();
 sky130_fd_sc_hd__fill_2 FILLER_23_270 ();
 sky130_fd_sc_hd__fill_1 FILLER_23_272 ();
 sky130_fd_sc_hd__fill_4 FILLER_23_315 ();
 sky130_fd_sc_hd__fill_4 FILLER_23_339 ();
 sky130_fd_sc_hd__fill_1 FILLER_23_361 ();
 sky130_fd_sc_hd__fill_2 FILLER_23_373 ();
 sky130_fd_sc_hd__fill_1 FILLER_23_401 ();
 sky130_fd_sc_hd__fill_4 FILLER_23_406 ();
 sky130_fd_sc_hd__fill_2 FILLER_23_410 ();
 sky130_fd_sc_hd__fill_1 FILLER_23_51 ();
 sky130_fd_sc_hd__fill_1 FILLER_23_59 ();
 sky130_fd_sc_hd__fill_2 FILLER_23_70 ();
 sky130_fd_sc_hd__fill_2 FILLER_24_100 ();
 sky130_fd_sc_hd__fill_1 FILLER_24_102 ();
 sky130_fd_sc_hd__fill_1 FILLER_24_136 ();
 sky130_fd_sc_hd__fill_2 FILLER_24_142 ();
 sky130_fd_sc_hd__fill_1 FILLER_24_163 ();
 sky130_fd_sc_hd__fill_2 FILLER_24_20 ();
 sky130_fd_sc_hd__fill_2 FILLER_24_224 ();
 sky130_fd_sc_hd__fill_2 FILLER_24_263 ();
 sky130_fd_sc_hd__fill_1 FILLER_24_29 ();
 sky130_fd_sc_hd__fill_1 FILLER_24_3 ();
 sky130_fd_sc_hd__fill_2 FILLER_24_325 ();
 sky130_fd_sc_hd__fill_2 FILLER_24_331 ();
 sky130_fd_sc_hd__fill_2 FILLER_24_357 ();
 sky130_fd_sc_hd__fill_1 FILLER_24_378 ();
 sky130_fd_sc_hd__fill_2 FILLER_24_387 ();
 sky130_fd_sc_hd__fill_1 FILLER_24_389 ();
 sky130_fd_sc_hd__fill_4 FILLER_24_391 ();
 sky130_fd_sc_hd__fill_4 FILLER_25_157 ();
 sky130_fd_sc_hd__fill_2 FILLER_25_161 ();
 sky130_fd_sc_hd__fill_1 FILLER_25_241 ();
 sky130_fd_sc_hd__fill_1 FILLER_25_299 ();
 sky130_fd_sc_hd__fill_1 FILLER_25_3 ();
 sky130_fd_sc_hd__fill_4 FILLER_25_301 ();
 sky130_fd_sc_hd__fill_2 FILLER_25_317 ();
 sky130_fd_sc_hd__fill_1 FILLER_25_330 ();
 sky130_fd_sc_hd__fill_1 FILLER_25_337 ();
 sky130_fd_sc_hd__fill_1 FILLER_25_349 ();
 sky130_fd_sc_hd__fill_2 FILLER_25_374 ();
 sky130_fd_sc_hd__fill_2 FILLER_25_409 ();
 sky130_fd_sc_hd__fill_1 FILLER_25_411 ();
 sky130_fd_sc_hd__fill_1 FILLER_26_197 ();
 sky130_fd_sc_hd__fill_1 FILLER_26_209 ();
 sky130_fd_sc_hd__fill_2 FILLER_26_252 ();
 sky130_fd_sc_hd__fill_2 FILLER_26_291 ();
 sky130_fd_sc_hd__fill_2 FILLER_26_324 ();
 sky130_fd_sc_hd__fill_1 FILLER_26_382 ();
 sky130_fd_sc_hd__fill_2 FILLER_26_40 ();
 sky130_fd_sc_hd__fill_2 FILLER_26_410 ();
 sky130_fd_sc_hd__fill_1 FILLER_26_49 ();
 sky130_fd_sc_hd__fill_2 FILLER_26_77 ();
 sky130_fd_sc_hd__fill_1 FILLER_26_94 ();
 sky130_fd_sc_hd__fill_2 FILLER_27_11 ();
 sky130_fd_sc_hd__fill_1 FILLER_27_124 ();
 sky130_fd_sc_hd__fill_2 FILLER_27_164 ();
 sky130_fd_sc_hd__fill_2 FILLER_27_175 ();
 sky130_fd_sc_hd__fill_2 FILLER_27_181 ();
 sky130_fd_sc_hd__fill_1 FILLER_27_187 ();
 sky130_fd_sc_hd__fill_1 FILLER_27_192 ();
 sky130_fd_sc_hd__fill_1 FILLER_27_232 ();
 sky130_fd_sc_hd__fill_2 FILLER_27_315 ();
 sky130_fd_sc_hd__fill_1 FILLER_27_317 ();
 sky130_fd_sc_hd__fill_1 FILLER_27_345 ();
 sky130_fd_sc_hd__fill_2 FILLER_27_365 ();
 sky130_fd_sc_hd__fill_2 FILLER_27_372 ();
 sky130_fd_sc_hd__fill_2 FILLER_27_389 ();
 sky130_fd_sc_hd__fill_4 FILLER_27_394 ();
 sky130_fd_sc_hd__fill_4 FILLER_27_407 ();
 sky130_fd_sc_hd__fill_1 FILLER_27_411 ();
 sky130_fd_sc_hd__fill_1 FILLER_27_50 ();
 sky130_fd_sc_hd__fill_1 FILLER_28_111 ();
 sky130_fd_sc_hd__fill_1 FILLER_28_139 ();
 sky130_fd_sc_hd__fill_1 FILLER_28_16 ();
 sky130_fd_sc_hd__fill_1 FILLER_28_175 ();
 sky130_fd_sc_hd__fill_1 FILLER_28_240 ();
 sky130_fd_sc_hd__fill_1 FILLER_28_269 ();
 sky130_fd_sc_hd__fill_2 FILLER_28_27 ();
 sky130_fd_sc_hd__fill_1 FILLER_28_29 ();
 sky130_fd_sc_hd__fill_1 FILLER_28_3 ();
 sky130_fd_sc_hd__fill_1 FILLER_28_31 ();
 sky130_fd_sc_hd__fill_2 FILLER_28_331 ();
 sky130_fd_sc_hd__fill_1 FILLER_28_333 ();
 sky130_fd_sc_hd__fill_2 FILLER_28_341 ();
 sky130_fd_sc_hd__fill_1 FILLER_28_343 ();
 sky130_fd_sc_hd__fill_1 FILLER_28_359 ();
 sky130_fd_sc_hd__fill_2 FILLER_28_374 ();
 sky130_fd_sc_hd__fill_1 FILLER_28_376 ();
 sky130_fd_sc_hd__fill_2 FILLER_28_383 ();
 sky130_fd_sc_hd__fill_1 FILLER_28_391 ();
 sky130_fd_sc_hd__fill_2 FILLER_28_41 ();
 sky130_fd_sc_hd__fill_1 FILLER_28_43 ();
 sky130_fd_sc_hd__fill_1 FILLER_28_55 ();
 sky130_fd_sc_hd__fill_2 FILLER_28_71 ();
 sky130_fd_sc_hd__fill_1 FILLER_28_80 ();
 sky130_fd_sc_hd__fill_1 FILLER_29_113 ();
 sky130_fd_sc_hd__fill_2 FILLER_29_148 ();
 sky130_fd_sc_hd__fill_2 FILLER_29_169 ();
 sky130_fd_sc_hd__fill_1 FILLER_29_226 ();
 sky130_fd_sc_hd__fill_1 FILLER_29_279 ();
 sky130_fd_sc_hd__fill_2 FILLER_29_3 ();
 sky130_fd_sc_hd__fill_2 FILLER_29_357 ();
 sky130_fd_sc_hd__fill_1 FILLER_29_359 ();
 sky130_fd_sc_hd__fill_2 FILLER_29_368 ();
 sky130_fd_sc_hd__fill_2 FILLER_29_379 ();
 sky130_fd_sc_hd__fill_1 FILLER_29_381 ();
 sky130_fd_sc_hd__fill_1 FILLER_29_386 ();
 sky130_fd_sc_hd__fill_2 FILLER_29_397 ();
 sky130_fd_sc_hd__fill_1 FILLER_29_399 ();
 sky130_fd_sc_hd__fill_1 FILLER_29_411 ();
 sky130_fd_sc_hd__fill_1 FILLER_29_50 ();
 sky130_fd_sc_hd__fill_2 FILLER_29_89 ();
 sky130_fd_sc_hd__fill_1 FILLER_2_115 ();
 sky130_fd_sc_hd__fill_2 FILLER_2_159 ();
 sky130_fd_sc_hd__fill_1 FILLER_2_19 ();
 sky130_fd_sc_hd__fill_2 FILLER_2_200 ();
 sky130_fd_sc_hd__fill_1 FILLER_2_206 ();
 sky130_fd_sc_hd__fill_2 FILLER_2_261 ();
 sky130_fd_sc_hd__fill_2 FILLER_2_276 ();
 sky130_fd_sc_hd__fill_2 FILLER_2_298 ();
 sky130_fd_sc_hd__fill_2 FILLER_2_3 ();
 sky130_fd_sc_hd__fill_2 FILLER_2_31 ();
 sky130_fd_sc_hd__fill_2 FILLER_2_331 ();
 sky130_fd_sc_hd__fill_1 FILLER_2_372 ();
 sky130_fd_sc_hd__fill_4 FILLER_2_38 ();
 sky130_fd_sc_hd__fill_4 FILLER_2_385 ();
 sky130_fd_sc_hd__fill_1 FILLER_2_389 ();
 sky130_fd_sc_hd__fill_4 FILLER_2_391 ();
 sky130_fd_sc_hd__fill_2 FILLER_2_395 ();
 sky130_fd_sc_hd__fill_8 FILLER_2_401 ();
 sky130_fd_sc_hd__fill_2 FILLER_2_409 ();
 sky130_fd_sc_hd__fill_1 FILLER_2_411 ();
 sky130_fd_sc_hd__fill_2 FILLER_2_42 ();
 sky130_fd_sc_hd__fill_1 FILLER_2_60 ();
 sky130_fd_sc_hd__fill_2 FILLER_2_70 ();
 sky130_fd_sc_hd__fill_1 FILLER_2_72 ();
 sky130_fd_sc_hd__fill_2 FILLER_2_88 ();
 sky130_fd_sc_hd__fill_1 FILLER_30_118 ();
 sky130_fd_sc_hd__fill_1 FILLER_30_171 ();
 sky130_fd_sc_hd__fill_1 FILLER_30_186 ();
 sky130_fd_sc_hd__fill_1 FILLER_30_199 ();
 sky130_fd_sc_hd__fill_1 FILLER_30_23 ();
 sky130_fd_sc_hd__fill_1 FILLER_30_231 ();
 sky130_fd_sc_hd__fill_1 FILLER_30_293 ();
 sky130_fd_sc_hd__fill_1 FILLER_30_299 ();
 sky130_fd_sc_hd__fill_4 FILLER_30_323 ();
 sky130_fd_sc_hd__fill_2 FILLER_30_327 ();
 sky130_fd_sc_hd__fill_1 FILLER_30_329 ();
 sky130_fd_sc_hd__fill_1 FILLER_30_335 ();
 sky130_fd_sc_hd__fill_4 FILLER_30_370 ();
 sky130_fd_sc_hd__fill_2 FILLER_30_374 ();
 sky130_fd_sc_hd__fill_1 FILLER_30_386 ();
 sky130_fd_sc_hd__fill_4 FILLER_30_391 ();
 sky130_fd_sc_hd__fill_2 FILLER_30_404 ();
 sky130_fd_sc_hd__fill_1 FILLER_30_411 ();
 sky130_fd_sc_hd__fill_1 FILLER_30_60 ();
 sky130_fd_sc_hd__fill_2 FILLER_30_64 ();
 sky130_fd_sc_hd__fill_1 FILLER_30_66 ();
 sky130_fd_sc_hd__fill_1 FILLER_31_166 ();
 sky130_fd_sc_hd__fill_1 FILLER_31_191 ();
 sky130_fd_sc_hd__fill_1 FILLER_31_213 ();
 sky130_fd_sc_hd__fill_1 FILLER_31_241 ();
 sky130_fd_sc_hd__fill_2 FILLER_31_263 ();
 sky130_fd_sc_hd__fill_1 FILLER_31_292 ();
 sky130_fd_sc_hd__fill_4 FILLER_31_296 ();
 sky130_fd_sc_hd__fill_4 FILLER_31_3 ();
 sky130_fd_sc_hd__fill_1 FILLER_31_301 ();
 sky130_fd_sc_hd__fill_4 FILLER_31_316 ();
 sky130_fd_sc_hd__fill_2 FILLER_31_320 ();
 sky130_fd_sc_hd__fill_2 FILLER_31_342 ();
 sky130_fd_sc_hd__fill_2 FILLER_31_351 ();
 sky130_fd_sc_hd__fill_1 FILLER_31_353 ();
 sky130_fd_sc_hd__fill_4 FILLER_31_372 ();
 sky130_fd_sc_hd__fill_4 FILLER_31_382 ();
 sky130_fd_sc_hd__fill_2 FILLER_31_386 ();
 sky130_fd_sc_hd__fill_4 FILLER_31_394 ();
 sky130_fd_sc_hd__fill_4 FILLER_31_407 ();
 sky130_fd_sc_hd__fill_1 FILLER_31_411 ();
 sky130_fd_sc_hd__fill_2 FILLER_31_84 ();
 sky130_fd_sc_hd__fill_1 FILLER_31_86 ();
 sky130_fd_sc_hd__fill_1 FILLER_32_122 ();
 sky130_fd_sc_hd__fill_1 FILLER_32_151 ();
 sky130_fd_sc_hd__fill_1 FILLER_32_182 ();
 sky130_fd_sc_hd__fill_2 FILLER_32_190 ();
 sky130_fd_sc_hd__fill_1 FILLER_32_192 ();
 sky130_fd_sc_hd__fill_1 FILLER_32_221 ();
 sky130_fd_sc_hd__fill_2 FILLER_32_259 ();
 sky130_fd_sc_hd__fill_1 FILLER_32_261 ();
 sky130_fd_sc_hd__fill_1 FILLER_32_271 ();
 sky130_fd_sc_hd__fill_1 FILLER_32_292 ();
 sky130_fd_sc_hd__fill_2 FILLER_32_308 ();
 sky130_fd_sc_hd__fill_4 FILLER_32_324 ();
 sky130_fd_sc_hd__fill_2 FILLER_32_328 ();
 sky130_fd_sc_hd__fill_4 FILLER_32_334 ();
 sky130_fd_sc_hd__fill_2 FILLER_32_338 ();
 sky130_fd_sc_hd__fill_2 FILLER_32_344 ();
 sky130_fd_sc_hd__fill_2 FILLER_32_349 ();
 sky130_fd_sc_hd__fill_2 FILLER_32_371 ();
 sky130_fd_sc_hd__fill_1 FILLER_32_38 ();
 sky130_fd_sc_hd__fill_2 FILLER_32_387 ();
 sky130_fd_sc_hd__fill_1 FILLER_32_389 ();
 sky130_fd_sc_hd__fill_1 FILLER_32_411 ();
 sky130_fd_sc_hd__fill_1 FILLER_32_48 ();
 sky130_fd_sc_hd__fill_1 FILLER_32_64 ();
 sky130_fd_sc_hd__fill_4 FILLER_32_91 ();
 sky130_fd_sc_hd__fill_2 FILLER_33_104 ();
 sky130_fd_sc_hd__fill_1 FILLER_33_141 ();
 sky130_fd_sc_hd__fill_2 FILLER_33_146 ();
 sky130_fd_sc_hd__fill_1 FILLER_33_17 ();
 sky130_fd_sc_hd__fill_2 FILLER_33_201 ();
 sky130_fd_sc_hd__fill_1 FILLER_33_203 ();
 sky130_fd_sc_hd__fill_2 FILLER_33_238 ();
 sky130_fd_sc_hd__fill_2 FILLER_33_261 ();
 sky130_fd_sc_hd__fill_1 FILLER_33_292 ();
 sky130_fd_sc_hd__fill_2 FILLER_33_298 ();
 sky130_fd_sc_hd__fill_4 FILLER_33_321 ();
 sky130_fd_sc_hd__fill_2 FILLER_33_334 ();
 sky130_fd_sc_hd__fill_4 FILLER_33_356 ();
 sky130_fd_sc_hd__fill_2 FILLER_33_361 ();
 sky130_fd_sc_hd__fill_1 FILLER_33_367 ();
 sky130_fd_sc_hd__fill_1 FILLER_33_391 ();
 sky130_fd_sc_hd__fill_1 FILLER_33_55 ();
 sky130_fd_sc_hd__fill_1 FILLER_34_104 ();
 sky130_fd_sc_hd__fill_1 FILLER_34_111 ();
 sky130_fd_sc_hd__fill_1 FILLER_34_139 ();
 sky130_fd_sc_hd__fill_1 FILLER_34_186 ();
 sky130_fd_sc_hd__fill_2 FILLER_34_211 ();
 sky130_fd_sc_hd__fill_1 FILLER_34_22 ();
 sky130_fd_sc_hd__fill_2 FILLER_34_233 ();
 sky130_fd_sc_hd__fill_2 FILLER_34_268 ();
 sky130_fd_sc_hd__fill_1 FILLER_34_271 ();
 sky130_fd_sc_hd__fill_2 FILLER_34_28 ();
 sky130_fd_sc_hd__fill_1 FILLER_34_297 ();
 sky130_fd_sc_hd__fill_2 FILLER_34_3 ();
 sky130_fd_sc_hd__fill_2 FILLER_34_318 ();
 sky130_fd_sc_hd__fill_2 FILLER_34_327 ();
 sky130_fd_sc_hd__fill_1 FILLER_34_329 ();
 sky130_fd_sc_hd__fill_2 FILLER_34_335 ();
 sky130_fd_sc_hd__fill_1 FILLER_34_344 ();
 sky130_fd_sc_hd__fill_1 FILLER_34_368 ();
 sky130_fd_sc_hd__fill_4 FILLER_34_381 ();
 sky130_fd_sc_hd__fill_1 FILLER_34_385 ();
 sky130_fd_sc_hd__fill_1 FILLER_34_389 ();
 sky130_fd_sc_hd__fill_2 FILLER_34_391 ();
 sky130_fd_sc_hd__fill_8 FILLER_34_400 ();
 sky130_fd_sc_hd__fill_4 FILLER_34_408 ();
 sky130_fd_sc_hd__fill_2 FILLER_34_58 ();
 sky130_fd_sc_hd__fill_1 FILLER_34_60 ();
 sky130_fd_sc_hd__fill_1 FILLER_35_179 ();
 sky130_fd_sc_hd__fill_1 FILLER_35_181 ();
 sky130_fd_sc_hd__fill_4 FILLER_35_232 ();
 sky130_fd_sc_hd__fill_1 FILLER_35_236 ();
 sky130_fd_sc_hd__fill_1 FILLER_35_261 ();
 sky130_fd_sc_hd__fill_1 FILLER_35_287 ();
 sky130_fd_sc_hd__fill_2 FILLER_35_297 ();
 sky130_fd_sc_hd__fill_1 FILLER_35_299 ();
 sky130_fd_sc_hd__fill_2 FILLER_35_309 ();
 sky130_fd_sc_hd__fill_1 FILLER_35_311 ();
 sky130_fd_sc_hd__fill_2 FILLER_35_330 ();
 sky130_fd_sc_hd__fill_1 FILLER_35_332 ();
 sky130_fd_sc_hd__fill_2 FILLER_35_341 ();
 sky130_fd_sc_hd__fill_2 FILLER_35_351 ();
 sky130_fd_sc_hd__fill_1 FILLER_35_353 ();
 sky130_fd_sc_hd__fill_2 FILLER_35_357 ();
 sky130_fd_sc_hd__fill_1 FILLER_35_359 ();
 sky130_fd_sc_hd__fill_2 FILLER_35_36 ();
 sky130_fd_sc_hd__fill_1 FILLER_35_361 ();
 sky130_fd_sc_hd__fill_1 FILLER_35_396 ();
 sky130_fd_sc_hd__fill_8 FILLER_35_404 ();
 sky130_fd_sc_hd__fill_2 FILLER_35_58 ();
 sky130_fd_sc_hd__fill_1 FILLER_35_84 ();
 sky130_fd_sc_hd__fill_2 FILLER_35_91 ();
 sky130_fd_sc_hd__fill_1 FILLER_36_100 ();
 sky130_fd_sc_hd__fill_2 FILLER_36_138 ();
 sky130_fd_sc_hd__fill_4 FILLER_36_16 ();
 sky130_fd_sc_hd__fill_1 FILLER_36_20 ();
 sky130_fd_sc_hd__fill_1 FILLER_36_211 ();
 sky130_fd_sc_hd__fill_2 FILLER_36_254 ();
 sky130_fd_sc_hd__fill_2 FILLER_36_268 ();
 sky130_fd_sc_hd__fill_1 FILLER_36_275 ();
 sky130_fd_sc_hd__fill_4 FILLER_36_3 ();
 sky130_fd_sc_hd__fill_2 FILLER_36_305 ();
 sky130_fd_sc_hd__fill_2 FILLER_36_31 ();
 sky130_fd_sc_hd__fill_1 FILLER_36_313 ();
 sky130_fd_sc_hd__fill_4 FILLER_36_324 ();
 sky130_fd_sc_hd__fill_2 FILLER_36_328 ();
 sky130_fd_sc_hd__fill_2 FILLER_36_338 ();
 sky130_fd_sc_hd__fill_2 FILLER_36_354 ();
 sky130_fd_sc_hd__fill_1 FILLER_36_365 ();
 sky130_fd_sc_hd__fill_1 FILLER_36_369 ();
 sky130_fd_sc_hd__fill_1 FILLER_36_373 ();
 sky130_fd_sc_hd__fill_1 FILLER_36_389 ();
 sky130_fd_sc_hd__fill_1 FILLER_36_391 ();
 sky130_fd_sc_hd__fill_1 FILLER_36_42 ();
 sky130_fd_sc_hd__fill_1 FILLER_36_67 ();
 sky130_fd_sc_hd__fill_2 FILLER_36_7 ();
 sky130_fd_sc_hd__fill_2 FILLER_37_127 ();
 sky130_fd_sc_hd__fill_1 FILLER_37_129 ();
 sky130_fd_sc_hd__fill_1 FILLER_37_24 ();
 sky130_fd_sc_hd__fill_1 FILLER_37_252 ();
 sky130_fd_sc_hd__fill_1 FILLER_37_29 ();
 sky130_fd_sc_hd__fill_2 FILLER_37_291 ();
 sky130_fd_sc_hd__fill_2 FILLER_37_298 ();
 sky130_fd_sc_hd__fill_1 FILLER_37_3 ();
 sky130_fd_sc_hd__fill_2 FILLER_37_304 ();
 sky130_fd_sc_hd__fill_1 FILLER_37_314 ();
 sky130_fd_sc_hd__fill_1 FILLER_37_318 ();
 sky130_fd_sc_hd__fill_4 FILLER_37_326 ();
 sky130_fd_sc_hd__fill_1 FILLER_37_331 ();
 sky130_fd_sc_hd__fill_8 FILLER_37_345 ();
 sky130_fd_sc_hd__fill_1 FILLER_37_353 ();
 sky130_fd_sc_hd__fill_2 FILLER_37_361 ();
 sky130_fd_sc_hd__fill_2 FILLER_37_381 ();
 sky130_fd_sc_hd__fill_1 FILLER_37_391 ();
 sky130_fd_sc_hd__fill_1 FILLER_37_51 ();
 sky130_fd_sc_hd__fill_2 FILLER_37_61 ();
 sky130_fd_sc_hd__fill_1 FILLER_37_98 ();
 sky130_fd_sc_hd__fill_4 FILLER_3_147 ();
 sky130_fd_sc_hd__fill_1 FILLER_3_179 ();
 sky130_fd_sc_hd__fill_1 FILLER_3_188 ();
 sky130_fd_sc_hd__fill_1 FILLER_3_203 ();
 sky130_fd_sc_hd__fill_1 FILLER_3_208 ();
 sky130_fd_sc_hd__fill_1 FILLER_3_236 ();
 sky130_fd_sc_hd__fill_2 FILLER_3_25 ();
 sky130_fd_sc_hd__fill_2 FILLER_3_3 ();
 sky130_fd_sc_hd__fill_1 FILLER_3_331 ();
 sky130_fd_sc_hd__fill_2 FILLER_3_35 ();
 sky130_fd_sc_hd__fill_4 FILLER_3_356 ();
 sky130_fd_sc_hd__fill_1 FILLER_3_367 ();
 sky130_fd_sc_hd__fill_2 FILLER_3_379 ();
 sky130_fd_sc_hd__fill_1 FILLER_3_381 ();
 sky130_fd_sc_hd__fill_1 FILLER_3_411 ();
 sky130_fd_sc_hd__fill_1 FILLER_3_44 ();
 sky130_fd_sc_hd__fill_1 FILLER_3_88 ();
 sky130_fd_sc_hd__fill_1 FILLER_4_104 ();
 sky130_fd_sc_hd__fill_2 FILLER_4_112 ();
 sky130_fd_sc_hd__fill_4 FILLER_4_146 ();
 sky130_fd_sc_hd__fill_4 FILLER_4_151 ();
 sky130_fd_sc_hd__fill_2 FILLER_4_158 ();
 sky130_fd_sc_hd__fill_4 FILLER_4_16 ();
 sky130_fd_sc_hd__fill_1 FILLER_4_160 ();
 sky130_fd_sc_hd__fill_2 FILLER_4_208 ();
 sky130_fd_sc_hd__fill_1 FILLER_4_235 ();
 sky130_fd_sc_hd__fill_2 FILLER_4_279 ();
 sky130_fd_sc_hd__fill_2 FILLER_4_288 ();
 sky130_fd_sc_hd__fill_2 FILLER_4_3 ();
 sky130_fd_sc_hd__fill_1 FILLER_4_343 ();
 sky130_fd_sc_hd__fill_2 FILLER_4_398 ();
 sky130_fd_sc_hd__fill_1 FILLER_4_400 ();
 sky130_fd_sc_hd__fill_2 FILLER_4_42 ();
 sky130_fd_sc_hd__fill_1 FILLER_4_44 ();
 sky130_fd_sc_hd__fill_2 FILLER_4_49 ();
 sky130_fd_sc_hd__fill_1 FILLER_4_5 ();
 sky130_fd_sc_hd__fill_1 FILLER_4_51 ();
 sky130_fd_sc_hd__fill_2 FILLER_4_55 ();
 sky130_fd_sc_hd__fill_1 FILLER_4_68 ();
 sky130_fd_sc_hd__fill_4 FILLER_4_97 ();
 sky130_fd_sc_hd__fill_1 FILLER_5_108 ();
 sky130_fd_sc_hd__fill_1 FILLER_5_114 ();
 sky130_fd_sc_hd__fill_1 FILLER_5_119 ();
 sky130_fd_sc_hd__fill_1 FILLER_5_132 ();
 sky130_fd_sc_hd__fill_1 FILLER_5_159 ();
 sky130_fd_sc_hd__fill_1 FILLER_5_198 ();
 sky130_fd_sc_hd__fill_1 FILLER_5_226 ();
 sky130_fd_sc_hd__fill_1 FILLER_5_25 ();
 sky130_fd_sc_hd__fill_2 FILLER_5_256 ();
 sky130_fd_sc_hd__fill_1 FILLER_5_296 ();
 sky130_fd_sc_hd__fill_2 FILLER_5_3 ();
 sky130_fd_sc_hd__fill_2 FILLER_5_31 ();
 sky130_fd_sc_hd__fill_1 FILLER_5_330 ();
 sky130_fd_sc_hd__fill_1 FILLER_5_37 ();
 sky130_fd_sc_hd__fill_2 FILLER_5_390 ();
 sky130_fd_sc_hd__fill_1 FILLER_5_392 ();
 sky130_fd_sc_hd__fill_1 FILLER_5_411 ();
 sky130_fd_sc_hd__fill_2 FILLER_5_53 ();
 sky130_fd_sc_hd__fill_2 FILLER_5_67 ();
 sky130_fd_sc_hd__fill_1 FILLER_5_69 ();
 sky130_fd_sc_hd__fill_1 FILLER_6_116 ();
 sky130_fd_sc_hd__fill_1 FILLER_6_120 ();
 sky130_fd_sc_hd__fill_1 FILLER_6_155 ();
 sky130_fd_sc_hd__fill_2 FILLER_6_211 ();
 sky130_fd_sc_hd__fill_2 FILLER_6_228 ();
 sky130_fd_sc_hd__fill_1 FILLER_6_26 ();
 sky130_fd_sc_hd__fill_4 FILLER_6_3 ();
 sky130_fd_sc_hd__fill_1 FILLER_6_31 ();
 sky130_fd_sc_hd__fill_1 FILLER_6_329 ();
 sky130_fd_sc_hd__fill_2 FILLER_6_381 ();
 sky130_fd_sc_hd__fill_2 FILLER_6_409 ();
 sky130_fd_sc_hd__fill_1 FILLER_6_411 ();
 sky130_fd_sc_hd__fill_4 FILLER_6_57 ();
 sky130_fd_sc_hd__fill_2 FILLER_6_7 ();
 sky130_fd_sc_hd__fill_1 FILLER_6_89 ();
 sky130_fd_sc_hd__fill_1 FILLER_6_91 ();
 sky130_fd_sc_hd__fill_1 FILLER_7_157 ();
 sky130_fd_sc_hd__fill_2 FILLER_7_181 ();
 sky130_fd_sc_hd__fill_8 FILLER_7_241 ();
 sky130_fd_sc_hd__fill_2 FILLER_7_26 ();
 sky130_fd_sc_hd__fill_2 FILLER_7_272 ();
 sky130_fd_sc_hd__fill_1 FILLER_7_277 ();
 sky130_fd_sc_hd__fill_2 FILLER_7_298 ();
 sky130_fd_sc_hd__fill_4 FILLER_7_305 ();
 sky130_fd_sc_hd__fill_1 FILLER_7_339 ();
 sky130_fd_sc_hd__fill_1 FILLER_7_381 ();
 sky130_fd_sc_hd__fill_2 FILLER_7_409 ();
 sky130_fd_sc_hd__fill_1 FILLER_7_411 ();
 sky130_fd_sc_hd__fill_1 FILLER_7_51 ();
 sky130_fd_sc_hd__fill_1 FILLER_7_84 ();
 sky130_fd_sc_hd__fill_1 FILLER_7_99 ();
 sky130_fd_sc_hd__fill_1 FILLER_8_13 ();
 sky130_fd_sc_hd__fill_1 FILLER_8_143 ();
 sky130_fd_sc_hd__fill_4 FILLER_8_171 ();
 sky130_fd_sc_hd__fill_2 FILLER_8_182 ();
 sky130_fd_sc_hd__fill_1 FILLER_8_197 ();
 sky130_fd_sc_hd__fill_1 FILLER_8_21 ();
 sky130_fd_sc_hd__fill_1 FILLER_8_211 ();
 sky130_fd_sc_hd__fill_1 FILLER_8_225 ();
 sky130_fd_sc_hd__fill_1 FILLER_8_29 ();
 sky130_fd_sc_hd__fill_2 FILLER_8_3 ();
 sky130_fd_sc_hd__fill_2 FILLER_8_31 ();
 sky130_fd_sc_hd__fill_1 FILLER_8_314 ();
 sky130_fd_sc_hd__fill_1 FILLER_8_33 ();
 sky130_fd_sc_hd__fill_1 FILLER_8_356 ();
 sky130_fd_sc_hd__fill_1 FILLER_8_360 ();
 sky130_fd_sc_hd__fill_1 FILLER_8_380 ();
 sky130_fd_sc_hd__fill_1 FILLER_8_389 ();
 sky130_fd_sc_hd__fill_2 FILLER_8_409 ();
 sky130_fd_sc_hd__fill_1 FILLER_8_411 ();
 sky130_fd_sc_hd__fill_1 FILLER_8_5 ();
 sky130_fd_sc_hd__fill_1 FILLER_8_79 ();
 sky130_fd_sc_hd__fill_2 FILLER_9_178 ();
 sky130_fd_sc_hd__fill_1 FILLER_9_184 ();
 sky130_fd_sc_hd__fill_2 FILLER_9_194 ();
 sky130_fd_sc_hd__fill_1 FILLER_9_205 ();
 sky130_fd_sc_hd__fill_2 FILLER_9_209 ();
 sky130_fd_sc_hd__fill_1 FILLER_9_218 ();
 sky130_fd_sc_hd__fill_1 FILLER_9_239 ();
 sky130_fd_sc_hd__fill_2 FILLER_9_263 ();
 sky130_fd_sc_hd__fill_1 FILLER_9_299 ();
 sky130_fd_sc_hd__fill_1 FILLER_9_321 ();
 sky130_fd_sc_hd__fill_1 FILLER_9_333 ();
 sky130_fd_sc_hd__fill_1 FILLER_9_359 ();
 sky130_fd_sc_hd__fill_1 FILLER_9_381 ();
 sky130_fd_sc_hd__fill_2 FILLER_9_389 ();
 sky130_fd_sc_hd__fill_4 FILLER_9_408 ();
 sky130_fd_sc_hd__fill_1 FILLER_9_74 ();
 sky130_fd_sc_hd__fill_1 FILLER_9_91 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_0_Left_38 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_0_Right_0 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_10_Left_48 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_10_Right_10 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_11_Left_49 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_11_Right_11 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_12_Left_50 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_12_Right_12 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_13_Left_51 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_13_Right_13 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_14_Left_52 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_14_Right_14 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_15_Left_53 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_15_Right_15 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_16_Left_54 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_16_Right_16 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_17_Left_55 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_17_Right_17 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_18_Left_56 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_18_Right_18 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_19_Left_57 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_19_Right_19 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_1_Left_39 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_1_Right_1 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_20_Left_58 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_20_Right_20 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_21_Left_59 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_21_Right_21 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_22_Left_60 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_22_Right_22 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_23_Left_61 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_23_Right_23 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_24_Left_62 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_24_Right_24 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_25_Left_63 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_25_Right_25 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_26_Left_64 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_26_Right_26 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_27_Left_65 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_27_Right_27 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_28_Left_66 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_28_Right_28 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_29_Left_67 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_29_Right_29 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_2_Left_40 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_2_Right_2 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_30_Left_68 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_30_Right_30 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_31_Left_69 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_31_Right_31 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_32_Left_70 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_32_Right_32 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_33_Left_71 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_33_Right_33 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_34_Left_72 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_34_Right_34 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_35_Left_73 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_35_Right_35 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_36_Left_74 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_36_Right_36 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_37_Left_75 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_37_Right_37 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_3_Left_41 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_3_Right_3 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_4_Left_42 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_4_Right_4 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_5_Left_43 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_5_Right_5 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_6_Left_44 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_6_Right_6 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_7_Left_45 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_7_Right_7 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_8_Left_46 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_8_Right_8 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_9_Left_47 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_9_Right_9 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_76 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_77 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_78 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_79 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_80 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_81 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_82 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_83 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_84 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_85 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_86 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_87 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_88 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_147 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_148 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_149 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_150 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_151 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_152 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_153 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_11_154 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_11_155 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_11_156 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_11_157 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_11_158 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_11_159 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_160 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_161 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_162 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_163 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_164 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_165 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_166 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_167 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_168 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_169 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_170 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_171 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_172 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_173 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_174 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_175 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_176 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_177 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_178 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_179 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_15_180 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_15_181 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_15_182 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_15_183 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_15_184 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_15_185 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_186 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_187 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_188 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_189 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_190 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_191 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_192 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_17_193 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_17_194 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_17_195 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_17_196 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_17_197 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_17_198 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_199 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_200 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_201 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_202 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_203 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_204 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_205 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_19_206 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_19_207 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_19_208 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_19_209 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_19_210 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_19_211 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_89 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_90 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_91 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_92 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_93 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_94 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_212 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_213 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_214 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_215 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_216 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_217 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_218 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_21_219 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_21_220 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_21_221 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_21_222 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_21_223 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_21_224 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_225 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_226 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_227 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_228 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_229 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_230 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_231 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_23_232 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_23_233 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_23_234 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_23_235 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_23_236 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_23_237 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_238 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_239 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_240 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_241 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_242 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_243 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_244 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_25_245 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_25_246 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_25_247 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_25_248 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_25_249 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_25_250 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_26_251 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_26_252 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_26_253 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_26_254 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_26_255 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_26_256 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_26_257 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_27_258 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_27_259 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_27_260 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_27_261 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_27_262 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_27_263 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_28_264 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_28_265 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_28_266 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_28_267 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_28_268 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_28_269 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_28_270 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_29_271 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_29_272 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_29_273 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_29_274 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_29_275 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_29_276 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_100 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_101 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_95 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_96 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_97 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_98 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_99 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_30_277 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_30_278 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_30_279 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_30_280 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_30_281 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_30_282 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_30_283 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_31_284 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_31_285 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_31_286 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_31_287 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_31_288 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_31_289 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_32_290 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_32_291 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_32_292 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_32_293 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_32_294 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_32_295 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_32_296 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_33_297 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_33_298 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_33_299 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_33_300 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_33_301 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_33_302 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_34_303 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_34_304 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_34_305 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_34_306 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_34_307 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_34_308 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_34_309 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_35_310 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_35_311 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_35_312 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_35_313 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_35_314 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_35_315 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_36_316 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_36_317 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_36_318 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_36_319 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_36_320 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_36_321 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_36_322 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_37_323 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_37_324 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_37_325 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_37_326 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_37_327 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_37_328 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_37_329 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_37_330 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_37_331 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_37_332 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_37_333 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_37_334 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_37_335 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_102 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_103 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_104 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_105 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_106 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_107 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_108 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_109 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_110 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_111 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_112 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_113 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_114 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_115 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_116 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_117 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_118 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_119 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_120 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_121 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_122 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_123 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_124 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_125 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_126 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_127 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_128 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_129 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_130 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_131 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_132 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_133 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_134 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_135 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_136 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_137 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_138 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_139 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_140 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_141 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_142 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_143 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_144 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_145 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_146 ();
 sky130_fd_sc_hd__clkbuf_4 clkbuf_0_clk (.A(clk),
    .X(clknet_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_4_0_0_clk (.A(clknet_0_clk),
    .X(clknet_4_0_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_4_10_0_clk (.A(clknet_0_clk),
    .X(clknet_4_10_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_4_11_0_clk (.A(clknet_0_clk),
    .X(clknet_4_11_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_4_12_0_clk (.A(clknet_0_clk),
    .X(clknet_4_12_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_4_13_0_clk (.A(clknet_0_clk),
    .X(clknet_4_13_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_4_14_0_clk (.A(clknet_0_clk),
    .X(clknet_4_14_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_4_15_0_clk (.A(clknet_0_clk),
    .X(clknet_4_15_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_4_1_0_clk (.A(clknet_0_clk),
    .X(clknet_4_1_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_4_2_0_clk (.A(clknet_0_clk),
    .X(clknet_4_2_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_4_3_0_clk (.A(clknet_0_clk),
    .X(clknet_4_3_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_4_4_0_clk (.A(clknet_0_clk),
    .X(clknet_4_4_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_4_5_0_clk (.A(clknet_0_clk),
    .X(clknet_4_5_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_4_6_0_clk (.A(clknet_0_clk),
    .X(clknet_4_6_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_4_7_0_clk (.A(clknet_0_clk),
    .X(clknet_4_7_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_4_8_0_clk (.A(clknet_0_clk),
    .X(clknet_4_8_0_clk));
 sky130_fd_sc_hd__clkbuf_8 clkbuf_4_9_0_clk (.A(clknet_0_clk),
    .X(clknet_4_9_0_clk));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_5_0__f_clk (.A(clknet_4_0_0_clk),
    .X(clknet_5_0__leaf_clk));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_5_10__f_clk (.A(clknet_4_5_0_clk),
    .X(clknet_5_10__leaf_clk));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_5_11__f_clk (.A(clknet_4_5_0_clk),
    .X(clknet_5_11__leaf_clk));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_5_12__f_clk (.A(clknet_4_6_0_clk),
    .X(clknet_5_12__leaf_clk));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_5_13__f_clk (.A(clknet_4_6_0_clk),
    .X(clknet_5_13__leaf_clk));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_5_14__f_clk (.A(clknet_4_7_0_clk),
    .X(clknet_5_14__leaf_clk));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_5_15__f_clk (.A(clknet_4_7_0_clk),
    .X(clknet_5_15__leaf_clk));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_5_16__f_clk (.A(clknet_4_8_0_clk),
    .X(clknet_5_16__leaf_clk));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_5_17__f_clk (.A(clknet_4_8_0_clk),
    .X(clknet_5_17__leaf_clk));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_5_18__f_clk (.A(clknet_4_9_0_clk),
    .X(clknet_5_18__leaf_clk));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_5_19__f_clk (.A(clknet_4_9_0_clk),
    .X(clknet_5_19__leaf_clk));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_5_1__f_clk (.A(clknet_4_0_0_clk),
    .X(clknet_5_1__leaf_clk));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_5_20__f_clk (.A(clknet_4_10_0_clk),
    .X(clknet_5_20__leaf_clk));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_5_21__f_clk (.A(clknet_4_10_0_clk),
    .X(clknet_5_21__leaf_clk));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_5_22__f_clk (.A(clknet_4_11_0_clk),
    .X(clknet_5_22__leaf_clk));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_5_23__f_clk (.A(clknet_4_11_0_clk),
    .X(clknet_5_23__leaf_clk));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_5_24__f_clk (.A(clknet_4_12_0_clk),
    .X(clknet_5_24__leaf_clk));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_5_25__f_clk (.A(clknet_4_12_0_clk),
    .X(clknet_5_25__leaf_clk));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_5_26__f_clk (.A(clknet_4_13_0_clk),
    .X(clknet_5_26__leaf_clk));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_5_27__f_clk (.A(clknet_4_13_0_clk),
    .X(clknet_5_27__leaf_clk));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_5_28__f_clk (.A(clknet_4_14_0_clk),
    .X(clknet_5_28__leaf_clk));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_5_29__f_clk (.A(clknet_4_14_0_clk),
    .X(clknet_5_29__leaf_clk));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_5_2__f_clk (.A(clknet_4_1_0_clk),
    .X(clknet_5_2__leaf_clk));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_5_30__f_clk (.A(clknet_4_15_0_clk),
    .X(clknet_5_30__leaf_clk));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_5_31__f_clk (.A(clknet_4_15_0_clk),
    .X(clknet_5_31__leaf_clk));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_5_3__f_clk (.A(clknet_4_1_0_clk),
    .X(clknet_5_3__leaf_clk));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_5_4__f_clk (.A(clknet_4_2_0_clk),
    .X(clknet_5_4__leaf_clk));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_5_5__f_clk (.A(clknet_4_2_0_clk),
    .X(clknet_5_5__leaf_clk));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_5_6__f_clk (.A(clknet_4_3_0_clk),
    .X(clknet_5_6__leaf_clk));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_5_7__f_clk (.A(clknet_4_3_0_clk),
    .X(clknet_5_7__leaf_clk));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_5_8__f_clk (.A(clknet_4_4_0_clk),
    .X(clknet_5_8__leaf_clk));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_5_9__f_clk (.A(clknet_4_4_0_clk),
    .X(clknet_5_9__leaf_clk));
 sky130_fd_sc_hd__clkbuf_8 clkload0 (.A(clknet_5_1__leaf_clk));
 sky130_fd_sc_hd__clkinv_2 clkload1 (.A(clknet_5_3__leaf_clk));
 sky130_fd_sc_hd__clkinv_2 clkload10 (.A(clknet_5_20__leaf_clk));
 sky130_fd_sc_hd__clkbuf_8 clkload11 (.A(clknet_5_22__leaf_clk));
 sky130_fd_sc_hd__clkinv_2 clkload12 (.A(clknet_5_25__leaf_clk));
 sky130_fd_sc_hd__clkbuf_8 clkload13 (.A(clknet_5_26__leaf_clk));
 sky130_fd_sc_hd__clkbuf_8 clkload14 (.A(clknet_5_28__leaf_clk));
 sky130_fd_sc_hd__clkinv_2 clkload15 (.A(clknet_5_30__leaf_clk));
 sky130_fd_sc_hd__clkinv_2 clkload2 (.A(clknet_5_4__leaf_clk));
 sky130_fd_sc_hd__clkinv_2 clkload3 (.A(clknet_5_7__leaf_clk));
 sky130_fd_sc_hd__clkbuf_8 clkload4 (.A(clknet_5_9__leaf_clk));
 sky130_fd_sc_hd__bufinv_16 clkload5 (.A(clknet_5_11__leaf_clk));
 sky130_fd_sc_hd__clkinv_2 clkload6 (.A(clknet_5_12__leaf_clk));
 sky130_fd_sc_hd__clkbuf_8 clkload7 (.A(clknet_5_15__leaf_clk));
 sky130_fd_sc_hd__clkbuf_8 clkload8 (.A(clknet_5_17__leaf_clk));
 sky130_fd_sc_hd__clkbuf_8 clkload9 (.A(clknet_5_18__leaf_clk));
 sky130_fd_sc_hd__buf_6 clone252 (.A(\u_adc_decim/_0584_ ),
    .X(net252));
 sky130_fd_sc_hd__buf_2 fanout10 (.A(rst_n),
    .X(net10));
 sky130_fd_sc_hd__buf_4 place250 (.A(net251),
    .X(net250));
 sky130_fd_sc_hd__buf_4 place251 (.A(net10),
    .X(net251));
 sky130_fd_sc_hd__clkinv_1 \u_adc_decim/_0959_  (.A(\u_adc_decim/int3[9] ),
    .Y(\u_adc_decim/_0481_ ));
 sky130_fd_sc_hd__clkinv_1 \u_adc_decim/_0960_  (.A(\u_adc_decim/diff3_d[1] ),
    .Y(\u_adc_decim/_0482_ ));
 sky130_fd_sc_hd__clkinv_1 \u_adc_decim/_0961_  (.A(\u_adc_decim/comb2_r[11] ),
    .Y(\u_adc_decim/_0491_ ));
 sky130_fd_sc_hd__o21ai_2 \u_adc_decim/_0962_  (.A1(\u_adc_decim/_0541_ ),
    .A2(\u_adc_decim/_0580_ ),
    .B1(\u_adc_decim/_0542_ ),
    .Y(\u_adc_decim/_0581_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_0963_  (.A(\u_adc_decim/diff3_d[24] ),
    .B(\u_adc_decim/comb2_r[24] ),
    .X(\u_adc_decim/_0582_ ));
 sky130_fd_sc_hd__o21ai_1 \u_adc_decim/_0964_  (.A1(\u_adc_decim/_0582_ ),
    .A2(\u_adc_decim/_0581_ ),
    .B1(\u_adc_decim/strobe_d2 ),
    .Y(\u_adc_decim/_0583_ ));
 sky130_fd_sc_hd__a21oi_2 \u_adc_decim/_0965_  (.A1(\u_adc_decim/net253 ),
    .A2(\u_adc_decim/_0582_ ),
    .B1(\u_adc_decim/_0583_ ),
    .Y(\u_adc_decim/_0584_ ));
 sky130_fd_sc_hd__nand2b_1 \u_adc_decim/_0966_  (.A_N(\u_adc_decim/_0541_ ),
    .B(\u_adc_decim/_0542_ ),
    .Y(\u_adc_decim/_0585_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_0967_  (.A(\u_adc_decim/net140 ),
    .B(\u_adc_decim/_0585_ ),
    .Y(\u_adc_decim/_0586_ ));
 sky130_fd_sc_hd__a21oi_2 \u_adc_decim/_0968_  (.A1(net252),
    .A2(\u_adc_decim/_0586_ ),
    .B1(\u_adc_decim/_0540_ ),
    .Y(\u_adc_decim/_0224_ ));
 sky130_fd_sc_hd__mux2_1 \u_adc_decim/_0969_  (.A0(\u_adc_decim/diff3_d[24] ),
    .A1(\u_adc_decim/comb2_r[24] ),
    .S(\u_adc_decim/net243 ),
    .X(\u_adc_decim/_0223_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_0970_  (.A(adc_en),
    .B(\u_adc_decim/osr_cnt[0] ),
    .Y(\u_adc_decim/_0587_ ));
 sky130_fd_sc_hd__nand4_1 \u_adc_decim/_0971_  (.A(adc_en),
    .B(\u_adc_decim/osr_cnt[1] ),
    .C(\u_adc_decim/osr_cnt[2] ),
    .D(\u_adc_decim/osr_cnt[0] ),
    .Y(\u_adc_decim/_0588_ ));
 sky130_fd_sc_hd__clkinv_1 \u_adc_decim/_0972_  (.A(\u_adc_decim/comb2_r[12] ),
    .Y(\u_adc_decim/_0492_ ));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 \u_adc_decim/_0973_  (.A(\u_adc_decim/osr_cnt[3] ),
    .SLEEP(\u_adc_decim/_0588_ ),
    .X(\u_adc_decim/_0589_ ));
 sky130_fd_sc_hd__nand3_1 \u_adc_decim/_0974_  (.A(\u_adc_decim/osr_cnt[4] ),
    .B(\u_adc_decim/osr_cnt[5] ),
    .C(\u_adc_decim/_0589_ ),
    .Y(\u_adc_decim/_0590_ ));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 \u_adc_decim/_0975_  (.A(\u_adc_decim/osr_cnt[6] ),
    .SLEEP(\u_adc_decim/_0590_ ),
    .X(\u_adc_decim/_0591_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_0976_  (.A(\u_adc_decim/osr_cnt[7] ),
    .B(\u_adc_decim/_0591_ ),
    .Y(\u_adc_decim/_0592_ ));
 sky130_fd_sc_hd__clkinv_1 \u_adc_decim/_0977_  (.A(\u_adc_decim/net191 ),
    .Y(\u_adc_decim/_0000_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_0978_  (.A(\u_adc_decim/comb1_r[24] ),
    .B(\u_adc_decim/_0000_ ),
    .Y(\u_adc_decim/_0593_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_0979_  (.A(\u_adc_decim/diff1_d[22] ),
    .B(\u_adc_decim/int3[22] ),
    .X(\u_adc_decim/_0594_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_0980_  (.A(\u_adc_decim/diff1_d[20] ),
    .B(\u_adc_decim/int3[20] ),
    .X(\u_adc_decim/_0595_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_0981_  (.A(\u_adc_decim/diff1_d[18] ),
    .B(\u_adc_decim/int3[18] ),
    .X(\u_adc_decim/_0596_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_0982_  (.A(\u_adc_decim/diff1_d[16] ),
    .B(\u_adc_decim/int3[16] ),
    .X(\u_adc_decim/_0597_ ));
 sky130_fd_sc_hd__clkinv_1 \u_adc_decim/_0983_  (.A(\u_adc_decim/comb2_r[13] ),
    .Y(\u_adc_decim/_0493_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_0984_  (.A(\u_adc_decim/diff1_d[14] ),
    .B(\u_adc_decim/int3[14] ),
    .X(\u_adc_decim/_0598_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_0985_  (.A(\u_adc_decim/diff1_d[12] ),
    .B(\u_adc_decim/int3[12] ),
    .X(\u_adc_decim/_0599_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_0986_  (.A(\u_adc_decim/diff1_d[10] ),
    .B(\u_adc_decim/net214 ),
    .X(\u_adc_decim/_0600_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_0987_  (.A(\u_adc_decim/diff1_d[8] ),
    .B(\u_adc_decim/net216 ),
    .X(\u_adc_decim/_0601_ ));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 \u_adc_decim/_0988_  (.A(\u_adc_decim/int3[7] ),
    .SLEEP(\u_adc_decim/diff1_d[7] ),
    .X(\u_adc_decim/_0602_ ));
 sky130_fd_sc_hd__nand2b_1 \u_adc_decim/_0989_  (.A_N(\u_adc_decim/int3[7] ),
    .B(\u_adc_decim/diff1_d[7] ),
    .Y(\u_adc_decim/_0603_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_0990_  (.A(\u_adc_decim/diff1_d[6] ),
    .B(\u_adc_decim/int3[6] ),
    .Y(\u_adc_decim/_0604_ ));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 \u_adc_decim/_0991_  (.A(\u_adc_decim/int3[5] ),
    .SLEEP(\u_adc_decim/diff1_d[5] ),
    .X(\u_adc_decim/_0605_ ));
 sky130_fd_sc_hd__nand2b_1 \u_adc_decim/_0992_  (.A_N(\u_adc_decim/int3[5] ),
    .B(\u_adc_decim/diff1_d[5] ),
    .Y(\u_adc_decim/_0606_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_0993_  (.A(\u_adc_decim/diff1_d[4] ),
    .B(\u_adc_decim/int3[4] ),
    .Y(\u_adc_decim/_0607_ ));
 sky130_fd_sc_hd__clkinv_1 \u_adc_decim/_0994_  (.A(\u_adc_decim/comb2_r[14] ),
    .Y(\u_adc_decim/_0494_ ));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 \u_adc_decim/_0995_  (.A(\u_adc_decim/int3[3] ),
    .SLEEP(\u_adc_decim/diff1_d[3] ),
    .X(\u_adc_decim/_0608_ ));
 sky130_fd_sc_hd__nand2b_1 \u_adc_decim/_0996_  (.A_N(\u_adc_decim/int3[3] ),
    .B(\u_adc_decim/diff1_d[3] ),
    .Y(\u_adc_decim/_0609_ ));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 \u_adc_decim/_0997_  (.A(\u_adc_decim/net224 ),
    .SLEEP(\u_adc_decim/net232 ),
    .X(\u_adc_decim/_0610_ ));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 \u_adc_decim/_0998_  (.A(\u_adc_decim/diff1_d[0] ),
    .SLEEP(\u_adc_decim/int3[0] ),
    .X(\u_adc_decim/_0611_ ));
 sky130_fd_sc_hd__xnor2_2 \u_adc_decim/_0999_  (.A(\u_adc_decim/diff1_d[1] ),
    .B(\u_adc_decim/int3[1] ),
    .Y(\u_adc_decim/_0612_ ));
 sky130_fd_sc_hd__lpflow_isobufsrc_4 \u_adc_decim/_1000_  (.A(\u_adc_decim/_0612_ ),
    .SLEEP(\u_adc_decim/_0611_ ),
    .X(\u_adc_decim/_0613_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1001_  (.A(\u_adc_decim/diff1_d[2] ),
    .B(\u_adc_decim/int3[2] ),
    .Y(\u_adc_decim/_0614_ ));
 sky130_fd_sc_hd__o21ai_2 \u_adc_decim/_1002_  (.A1(\u_adc_decim/_0610_ ),
    .A2(\u_adc_decim/_0613_ ),
    .B1(\u_adc_decim/_0614_ ),
    .Y(\u_adc_decim/_0615_ ));
 sky130_fd_sc_hd__o21ai_2 \u_adc_decim/_1003_  (.A1(\u_adc_decim/diff1_d[2] ),
    .A2(\u_adc_decim/_0514_ ),
    .B1(\u_adc_decim/_0615_ ),
    .Y(\u_adc_decim/_0616_ ));
 sky130_fd_sc_hd__o21ai_2 \u_adc_decim/_1004_  (.A1(\u_adc_decim/_0608_ ),
    .A2(\u_adc_decim/_0616_ ),
    .B1(\u_adc_decim/_0609_ ),
    .Y(\u_adc_decim/_0617_ ));
 sky130_fd_sc_hd__clkinv_1 \u_adc_decim/_1005_  (.A(\u_adc_decim/comb2_r[15] ),
    .Y(\u_adc_decim/_0495_ ));
 sky130_fd_sc_hd__nand2b_4 \u_adc_decim/_1006_  (.A_N(\u_adc_decim/_0617_ ),
    .B(\u_adc_decim/_0607_ ),
    .Y(\u_adc_decim/_0618_ ));
 sky130_fd_sc_hd__o21ai_4 \u_adc_decim/_1007_  (.A1(\u_adc_decim/diff1_d[4] ),
    .A2(\u_adc_decim/_0515_ ),
    .B1(\u_adc_decim/_0618_ ),
    .Y(\u_adc_decim/_0619_ ));
 sky130_fd_sc_hd__o21ai_2 \u_adc_decim/_1008_  (.A1(\u_adc_decim/_0605_ ),
    .A2(\u_adc_decim/_0619_ ),
    .B1(\u_adc_decim/_0606_ ),
    .Y(\u_adc_decim/_0620_ ));
 sky130_fd_sc_hd__nand2b_4 \u_adc_decim/_1009_  (.A_N(\u_adc_decim/_0620_ ),
    .B(\u_adc_decim/_0604_ ),
    .Y(\u_adc_decim/_0621_ ));
 sky130_fd_sc_hd__o21ai_4 \u_adc_decim/_1010_  (.A1(\u_adc_decim/diff1_d[6] ),
    .A2(\u_adc_decim/_0516_ ),
    .B1(\u_adc_decim/_0621_ ),
    .Y(\u_adc_decim/_0622_ ));
 sky130_fd_sc_hd__o21ai_2 \u_adc_decim/_1011_  (.A1(\u_adc_decim/_0602_ ),
    .A2(\u_adc_decim/_0622_ ),
    .B1(\u_adc_decim/_0603_ ),
    .Y(\u_adc_decim/_0623_ ));
 sky130_fd_sc_hd__maj3_2 \u_adc_decim/_1012_  (.A(\u_adc_decim/diff1_d[8] ),
    .B(\u_adc_decim/_0623_ ),
    .C(\u_adc_decim/_0517_ ),
    .X(\u_adc_decim/_0624_ ));
 sky130_fd_sc_hd__maj3_2 \u_adc_decim/_1013_  (.A(\u_adc_decim/_0481_ ),
    .B(\u_adc_decim/_0624_ ),
    .C(\u_adc_decim/diff1_d[9] ),
    .X(\u_adc_decim/_0625_ ));
 sky130_fd_sc_hd__maj3_2 \u_adc_decim/_1014_  (.A(\u_adc_decim/diff1_d[10] ),
    .B(\u_adc_decim/_0625_ ),
    .C(\u_adc_decim/_0518_ ),
    .X(\u_adc_decim/_0626_ ));
 sky130_fd_sc_hd__maj3_2 \u_adc_decim/_1015_  (.A(\u_adc_decim/diff1_d[11] ),
    .B(\u_adc_decim/_0626_ ),
    .C(\u_adc_decim/_0519_ ),
    .X(\u_adc_decim/_0627_ ));
 sky130_fd_sc_hd__clkinv_1 \u_adc_decim/_1016_  (.A(\u_adc_decim/diff3_d[16] ),
    .Y(\u_adc_decim/_0496_ ));
 sky130_fd_sc_hd__maj3_2 \u_adc_decim/_1017_  (.A(\u_adc_decim/diff1_d[12] ),
    .B(\u_adc_decim/_0627_ ),
    .C(\u_adc_decim/_0520_ ),
    .X(\u_adc_decim/_0628_ ));
 sky130_fd_sc_hd__maj3_2 \u_adc_decim/_1018_  (.A(\u_adc_decim/diff1_d[13] ),
    .B(\u_adc_decim/_0628_ ),
    .C(\u_adc_decim/_0521_ ),
    .X(\u_adc_decim/_0629_ ));
 sky130_fd_sc_hd__maj3_2 \u_adc_decim/_1019_  (.A(\u_adc_decim/diff1_d[14] ),
    .B(\u_adc_decim/_0629_ ),
    .C(\u_adc_decim/_0522_ ),
    .X(\u_adc_decim/_0630_ ));
 sky130_fd_sc_hd__maj3_2 \u_adc_decim/_1020_  (.A(\u_adc_decim/diff1_d[15] ),
    .B(\u_adc_decim/_0630_ ),
    .C(\u_adc_decim/_0523_ ),
    .X(\u_adc_decim/_0631_ ));
 sky130_fd_sc_hd__nor2_4 \u_adc_decim/_1021_  (.A(\u_adc_decim/_0597_ ),
    .B(\u_adc_decim/_0631_ ),
    .Y(\u_adc_decim/_0632_ ));
 sky130_fd_sc_hd__a21oi_2 \u_adc_decim/_1022_  (.A1(\u_adc_decim/_0524_ ),
    .A2(\u_adc_decim/int3[16] ),
    .B1(\u_adc_decim/_0632_ ),
    .Y(\u_adc_decim/_0633_ ));
 sky130_fd_sc_hd__maj3_2 \u_adc_decim/_1023_  (.A(\u_adc_decim/diff1_d[17] ),
    .B(\u_adc_decim/_0633_ ),
    .C(\u_adc_decim/_0525_ ),
    .X(\u_adc_decim/_0634_ ));
 sky130_fd_sc_hd__maj3_2 \u_adc_decim/_1024_  (.A(\u_adc_decim/diff1_d[18] ),
    .B(\u_adc_decim/_0634_ ),
    .C(\u_adc_decim/_0526_ ),
    .X(\u_adc_decim/_0635_ ));
 sky130_fd_sc_hd__maj3_2 \u_adc_decim/_1025_  (.A(\u_adc_decim/diff1_d[19] ),
    .B(\u_adc_decim/_0635_ ),
    .C(\u_adc_decim/_0527_ ),
    .X(\u_adc_decim/_0636_ ));
 sky130_fd_sc_hd__maj3_2 \u_adc_decim/_1026_  (.A(\u_adc_decim/diff1_d[20] ),
    .B(\u_adc_decim/_0636_ ),
    .C(\u_adc_decim/_0528_ ),
    .X(\u_adc_decim/_0637_ ));
 sky130_fd_sc_hd__clkinv_1 \u_adc_decim/_1027_  (.A(\u_adc_decim/comb2_r[17] ),
    .Y(\u_adc_decim/_0497_ ));
 sky130_fd_sc_hd__maj3_2 \u_adc_decim/_1028_  (.A(\u_adc_decim/diff1_d[21] ),
    .B(\u_adc_decim/_0637_ ),
    .C(\u_adc_decim/_0529_ ),
    .X(\u_adc_decim/_0638_ ));
 sky130_fd_sc_hd__maj3_2 \u_adc_decim/_1029_  (.A(\u_adc_decim/diff1_d[22] ),
    .B(\u_adc_decim/_0638_ ),
    .C(\u_adc_decim/_0530_ ),
    .X(\u_adc_decim/_0639_ ));
 sky130_fd_sc_hd__maj3_2 \u_adc_decim/_1030_  (.A(\u_adc_decim/diff1_d[23] ),
    .B(\u_adc_decim/_0639_ ),
    .C(\u_adc_decim/_0531_ ),
    .X(\u_adc_decim/_0640_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1031_  (.A(\u_adc_decim/diff1_d[24] ),
    .B(\u_adc_decim/int3[24] ),
    .X(\u_adc_decim/_0641_ ));
 sky130_fd_sc_hd__xnor2_2 \u_adc_decim/_1032_  (.A(\u_adc_decim/_0641_ ),
    .B(\u_adc_decim/_0640_ ),
    .Y(\u_adc_decim/_0642_ ));
 sky130_fd_sc_hd__a21oi_2 \u_adc_decim/_1033_  (.A1(\u_adc_decim/_0000_ ),
    .A2(\u_adc_decim/_0642_ ),
    .B1(\u_adc_decim/_0593_ ),
    .Y(\u_adc_decim/_0222_ ));
 sky130_fd_sc_hd__nand3_1 \u_adc_decim/_1034_  (.A(\u_adc_decim/int1[9] ),
    .B(\u_adc_decim/int1[10] ),
    .C(\u_adc_decim/int1[11] ),
    .Y(\u_adc_decim/_0643_ ));
 sky130_fd_sc_hd__nand3_1 \u_adc_decim/_1035_  (.A(\u_adc_decim/int1[7] ),
    .B(\u_adc_decim/int1[8] ),
    .C(\u_adc_decim/int1[12] ),
    .Y(\u_adc_decim/_0644_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1036_  (.A(\u_adc_decim/_0643_ ),
    .B(\u_adc_decim/_0644_ ),
    .Y(\u_adc_decim/_0645_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1037_  (.A(\u_adc_decim/net13 ),
    .B(\u_adc_decim/net210 ),
    .Y(\u_adc_decim/_0646_ ));
 sky130_fd_sc_hd__clkinv_1 \u_adc_decim/_1038_  (.A(\u_adc_decim/comb2_r[18] ),
    .Y(\u_adc_decim/_0498_ ));
 sky130_fd_sc_hd__nand4_1 \u_adc_decim/_1039_  (.A(\u_adc_decim/int1[3] ),
    .B(\u_adc_decim/int1[4] ),
    .C(\u_adc_decim/int1[5] ),
    .D(\u_adc_decim/int1[6] ),
    .Y(\u_adc_decim/_0647_ ));
 sky130_fd_sc_hd__nand4_1 \u_adc_decim/_1040_  (.A(\u_adc_decim/net210 ),
    .B(\u_adc_decim/net208 ),
    .C(\u_adc_decim/net207 ),
    .D(adc_bs),
    .Y(\u_adc_decim/_0648_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1041_  (.A(\u_adc_decim/_0647_ ),
    .B(\u_adc_decim/_0648_ ),
    .Y(\u_adc_decim/_0649_ ));
 sky130_fd_sc_hd__nand4_1 \u_adc_decim/_1042_  (.A(\u_adc_decim/net13 ),
    .B(\u_adc_decim/int1[15] ),
    .C(\u_adc_decim/int1[16] ),
    .D(\u_adc_decim/int1[18] ),
    .Y(\u_adc_decim/_0650_ ));
 sky130_fd_sc_hd__nand3_1 \u_adc_decim/_1043_  (.A(\u_adc_decim/int1[13] ),
    .B(\u_adc_decim/int1[14] ),
    .C(\u_adc_decim/int1[17] ),
    .Y(\u_adc_decim/_0651_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1044_  (.A(\u_adc_decim/_0650_ ),
    .B(\u_adc_decim/_0651_ ),
    .Y(\u_adc_decim/_0652_ ));
 sky130_fd_sc_hd__nand3_1 \u_adc_decim/_1045_  (.A(\u_adc_decim/_0645_ ),
    .B(\u_adc_decim/_0649_ ),
    .C(\u_adc_decim/_0652_ ),
    .Y(\u_adc_decim/_0653_ ));
 sky130_fd_sc_hd__clkinv_1 \u_adc_decim/_1046_  (.A(\u_adc_decim/_0653_ ),
    .Y(\u_adc_decim/_0654_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1047_  (.A(\u_adc_decim/int1[19] ),
    .B(\u_adc_decim/_0654_ ),
    .Y(\u_adc_decim/_0655_ ));
 sky130_fd_sc_hd__and3_1 \u_adc_decim/_1048_  (.A(\u_adc_decim/int1[19] ),
    .B(\u_adc_decim/int1[20] ),
    .C(\u_adc_decim/_0654_ ),
    .X(\u_adc_decim/_0656_ ));
 sky130_fd_sc_hd__clkinv_1 \u_adc_decim/_1049_  (.A(\u_adc_decim/comb2_r[19] ),
    .Y(\u_adc_decim/_0499_ ));
 sky130_fd_sc_hd__and2_0 \u_adc_decim/_1050_  (.A(\u_adc_decim/int1[21] ),
    .B(\u_adc_decim/_0656_ ),
    .X(\u_adc_decim/_0657_ ));
 sky130_fd_sc_hd__nand3_1 \u_adc_decim/_1051_  (.A(\u_adc_decim/int1[22] ),
    .B(\u_adc_decim/int1[23] ),
    .C(\u_adc_decim/_0657_ ),
    .Y(\u_adc_decim/_0658_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1052_  (.A(\u_adc_decim/int1[24] ),
    .B(\u_adc_decim/_0658_ ),
    .Y(\u_adc_decim/_0221_ ));
 sky130_fd_sc_hd__mux2_1 \u_adc_decim/_1053_  (.A0(\u_adc_decim/diff2_d[24] ),
    .A1(\u_adc_decim/comb1_r[24] ),
    .S(\u_adc_decim/net244 ),
    .X(\u_adc_decim/_0220_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1054_  (.A(adc_en),
    .B(\u_adc_decim/int3[24] ),
    .Y(\u_adc_decim/_0659_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1055_  (.A(\u_adc_decim/int2[23] ),
    .B(\u_adc_decim/int3[23] ),
    .X(\u_adc_decim/_0660_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1056_  (.A(\u_adc_decim/int2[22] ),
    .B(\u_adc_decim/int3[22] ),
    .Y(\u_adc_decim/_0661_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1057_  (.A(\u_adc_decim/int2[22] ),
    .B(\u_adc_decim/int3[22] ),
    .Y(\u_adc_decim/_0662_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1058_  (.A(\u_adc_decim/int2[20] ),
    .B(\u_adc_decim/int3[20] ),
    .Y(\u_adc_decim/_0663_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1059_  (.A(\u_adc_decim/int2[17] ),
    .B(\u_adc_decim/int3[17] ),
    .X(\u_adc_decim/_0664_ ));
 sky130_fd_sc_hd__clkinv_1 \u_adc_decim/_1060_  (.A(\u_adc_decim/comb2_r[20] ),
    .Y(\u_adc_decim/_0500_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1061_  (.A(\u_adc_decim/int2[15] ),
    .B(\u_adc_decim/int3[15] ),
    .Y(\u_adc_decim/_0665_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1062_  (.A(\u_adc_decim/int2[13] ),
    .B(\u_adc_decim/int3[13] ),
    .Y(\u_adc_decim/_0666_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1063_  (.A(\u_adc_decim/int2[14] ),
    .B(\u_adc_decim/int3[14] ),
    .Y(\u_adc_decim/_0667_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1064_  (.A(\u_adc_decim/_0666_ ),
    .B(\u_adc_decim/_0667_ ),
    .Y(\u_adc_decim/_0668_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1065_  (.A1(\u_adc_decim/int2[14] ),
    .A2(\u_adc_decim/int3[14] ),
    .B1(\u_adc_decim/_0668_ ),
    .Y(\u_adc_decim/_0669_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1066_  (.A(\u_adc_decim/int2[15] ),
    .B(\u_adc_decim/int3[15] ),
    .Y(\u_adc_decim/_0670_ ));
 sky130_fd_sc_hd__o21ai_0 \u_adc_decim/_1067_  (.A1(\u_adc_decim/_0669_ ),
    .A2(\u_adc_decim/_0670_ ),
    .B1(\u_adc_decim/_0665_ ),
    .Y(\u_adc_decim/_0671_ ));
 sky130_fd_sc_hd__maj3_1 \u_adc_decim/_1068_  (.A(\u_adc_decim/int2[16] ),
    .B(\u_adc_decim/int3[16] ),
    .C(\u_adc_decim/_0671_ ),
    .X(\u_adc_decim/_0672_ ));
 sky130_fd_sc_hd__maj3_1 \u_adc_decim/_1069_  (.A(\u_adc_decim/int2[17] ),
    .B(\u_adc_decim/int3[17] ),
    .C(\u_adc_decim/_0672_ ),
    .X(\u_adc_decim/_0673_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1070_  (.A(\u_adc_decim/int2[18] ),
    .B(\u_adc_decim/int3[18] ),
    .X(\u_adc_decim/_0674_ ));
 sky130_fd_sc_hd__clkinv_1 \u_adc_decim/_1071_  (.A(\u_adc_decim/diff3_d[2] ),
    .Y(\u_adc_decim/_0483_ ));
 sky130_fd_sc_hd__clkinv_1 \u_adc_decim/_1072_  (.A(\u_adc_decim/comb2_r[21] ),
    .Y(\u_adc_decim/_0501_ ));
 sky130_fd_sc_hd__maj3_1 \u_adc_decim/_1073_  (.A(\u_adc_decim/int2[18] ),
    .B(\u_adc_decim/int3[18] ),
    .C(\u_adc_decim/_0673_ ),
    .X(\u_adc_decim/_0675_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1074_  (.A(\u_adc_decim/int2[19] ),
    .B(\u_adc_decim/int3[19] ),
    .X(\u_adc_decim/_0676_ ));
 sky130_fd_sc_hd__maj3_1 \u_adc_decim/_1075_  (.A(\u_adc_decim/int2[19] ),
    .B(\u_adc_decim/int3[19] ),
    .C(\u_adc_decim/_0675_ ),
    .X(\u_adc_decim/_0677_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1076_  (.A(\u_adc_decim/int2[20] ),
    .B(\u_adc_decim/int3[20] ),
    .X(\u_adc_decim/_0678_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1077_  (.A(\u_adc_decim/_0677_ ),
    .B(\u_adc_decim/_0678_ ),
    .Y(\u_adc_decim/_0679_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1078_  (.A(\u_adc_decim/int2[21] ),
    .B(\u_adc_decim/int3[21] ),
    .Y(\u_adc_decim/_0680_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1079_  (.A1(\u_adc_decim/_0663_ ),
    .A2(\u_adc_decim/_0679_ ),
    .B1(\u_adc_decim/_0680_ ),
    .Y(\u_adc_decim/_0681_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1080_  (.A1(\u_adc_decim/int2[21] ),
    .A2(\u_adc_decim/int3[21] ),
    .B1(\u_adc_decim/_0681_ ),
    .Y(\u_adc_decim/_0682_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1081_  (.A1(\u_adc_decim/_0661_ ),
    .A2(\u_adc_decim/_0682_ ),
    .B1(\u_adc_decim/_0662_ ),
    .Y(\u_adc_decim/_0683_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1082_  (.A(\u_adc_decim/_0660_ ),
    .B(\u_adc_decim/_0683_ ),
    .Y(\u_adc_decim/_0684_ ));
 sky130_fd_sc_hd__clkinv_1 \u_adc_decim/_1083_  (.A(\u_adc_decim/comb2_r[22] ),
    .Y(\u_adc_decim/_0502_ ));
 sky130_fd_sc_hd__nand3_1 \u_adc_decim/_1084_  (.A(\u_adc_decim/_0663_ ),
    .B(\u_adc_decim/_0679_ ),
    .C(\u_adc_decim/_0680_ ),
    .Y(\u_adc_decim/_0685_ ));
 sky130_fd_sc_hd__nand2b_1 \u_adc_decim/_1085_  (.A_N(\u_adc_decim/_0681_ ),
    .B(\u_adc_decim/_0685_ ),
    .Y(\u_adc_decim/_0686_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1086_  (.A(\u_adc_decim/_0677_ ),
    .B(\u_adc_decim/_0678_ ),
    .Y(\u_adc_decim/_0687_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1087_  (.A(\u_adc_decim/_0675_ ),
    .B(\u_adc_decim/_0676_ ),
    .Y(\u_adc_decim/_0688_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1088_  (.A(\u_adc_decim/_0673_ ),
    .B(\u_adc_decim/_0674_ ),
    .Y(\u_adc_decim/_0689_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1089_  (.A(\u_adc_decim/_0664_ ),
    .B(\u_adc_decim/_0672_ ),
    .Y(\u_adc_decim/_0690_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1090_  (.A(\u_adc_decim/int2[16] ),
    .B(\u_adc_decim/int3[16] ),
    .X(\u_adc_decim/_0691_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1091_  (.A(\u_adc_decim/_0671_ ),
    .B(\u_adc_decim/_0691_ ),
    .Y(\u_adc_decim/_0692_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1092_  (.A(\u_adc_decim/_0669_ ),
    .B(\u_adc_decim/_0670_ ),
    .Y(\u_adc_decim/_0693_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1093_  (.A(\u_adc_decim/int2[12] ),
    .B(\u_adc_decim/int3[12] ),
    .X(\u_adc_decim/_0694_ ));
 sky130_fd_sc_hd__clkinv_1 \u_adc_decim/_1094_  (.A(\u_adc_decim/net239 ),
    .Y(\u_adc_decim/_0503_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1095_  (.A(\u_adc_decim/int2[10] ),
    .B(\u_adc_decim/net214 ),
    .X(\u_adc_decim/_0695_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1096_  (.A(\u_adc_decim/net215 ),
    .B(\u_adc_decim/int2[9] ),
    .Y(\u_adc_decim/_0696_ ));
 sky130_fd_sc_hd__and2_0 \u_adc_decim/_1097_  (.A(\u_adc_decim/int2[8] ),
    .B(\u_adc_decim/net216 ),
    .X(\u_adc_decim/_0697_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1098_  (.A(\u_adc_decim/int2[8] ),
    .B(\u_adc_decim/net216 ),
    .Y(\u_adc_decim/_0698_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1099_  (.A(\u_adc_decim/int2[6] ),
    .B(\u_adc_decim/net218 ),
    .X(\u_adc_decim/_0699_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1100_  (.A(\u_adc_decim/int2[4] ),
    .B(\u_adc_decim/net220 ),
    .X(\u_adc_decim/_0700_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1101_  (.A(\u_adc_decim/net235 ),
    .B(\u_adc_decim/net224 ),
    .Y(\u_adc_decim/_0701_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1102_  (.A(\u_adc_decim/net236 ),
    .B(\u_adc_decim/net225 ),
    .Y(\u_adc_decim/_0702_ ));
 sky130_fd_sc_hd__xnor2_2 \u_adc_decim/_1103_  (.A(\u_adc_decim/net235 ),
    .B(\u_adc_decim/net224 ),
    .Y(\u_adc_decim/_0703_ ));
 sky130_fd_sc_hd__o21ai_1 \u_adc_decim/_1104_  (.A1(\u_adc_decim/_0702_ ),
    .A2(\u_adc_decim/_0703_ ),
    .B1(\u_adc_decim/_0701_ ),
    .Y(\u_adc_decim/_0704_ ));
 sky130_fd_sc_hd__clkinv_1 \u_adc_decim/_1105_  (.A(\u_adc_decim/comb1_r[8] ),
    .Y(\u_adc_decim/_0504_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1106_  (.A(\u_adc_decim/net234 ),
    .B(\u_adc_decim/net222 ),
    .X(\u_adc_decim/_0705_ ));
 sky130_fd_sc_hd__maj3_1 \u_adc_decim/_1107_  (.A(\u_adc_decim/net234 ),
    .B(\u_adc_decim/net222 ),
    .C(\u_adc_decim/_0704_ ),
    .X(\u_adc_decim/_0706_ ));
 sky130_fd_sc_hd__maj3_1 \u_adc_decim/_1108_  (.A(\u_adc_decim/int2[3] ),
    .B(\u_adc_decim/net221 ),
    .C(\u_adc_decim/_0706_ ),
    .X(\u_adc_decim/_0707_ ));
 sky130_fd_sc_hd__maj3_1 \u_adc_decim/_1109_  (.A(\u_adc_decim/int2[4] ),
    .B(\u_adc_decim/net220 ),
    .C(\u_adc_decim/_0707_ ),
    .X(\u_adc_decim/_0708_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1110_  (.A(\u_adc_decim/int2[5] ),
    .B(\u_adc_decim/net219 ),
    .X(\u_adc_decim/_0709_ ));
 sky130_fd_sc_hd__maj3_1 \u_adc_decim/_1111_  (.A(\u_adc_decim/int2[5] ),
    .B(\u_adc_decim/net219 ),
    .C(\u_adc_decim/_0708_ ),
    .X(\u_adc_decim/_0710_ ));
 sky130_fd_sc_hd__maj3_2 \u_adc_decim/_1112_  (.A(\u_adc_decim/int2[6] ),
    .B(\u_adc_decim/net218 ),
    .C(\u_adc_decim/_0710_ ),
    .X(\u_adc_decim/_0711_ ));
 sky130_fd_sc_hd__maj3_1 \u_adc_decim/_1113_  (.A(\u_adc_decim/int2[7] ),
    .B(\u_adc_decim/net217 ),
    .C(\u_adc_decim/_0711_ ),
    .X(\u_adc_decim/_0712_ ));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 \u_adc_decim/_1114_  (.A(\u_adc_decim/_0712_ ),
    .SLEEP(\u_adc_decim/_0698_ ),
    .X(\u_adc_decim/_0713_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1115_  (.A(\u_adc_decim/net215 ),
    .B(\u_adc_decim/int2[9] ),
    .X(\u_adc_decim/_0714_ ));
 sky130_fd_sc_hd__clkinv_1 \u_adc_decim/_1116_  (.A(\u_adc_decim/comb1_r[12] ),
    .Y(\u_adc_decim/_0505_ ));
 sky130_fd_sc_hd__o21ai_1 \u_adc_decim/_1117_  (.A1(\u_adc_decim/_0697_ ),
    .A2(\u_adc_decim/_0713_ ),
    .B1(\u_adc_decim/_0714_ ),
    .Y(\u_adc_decim/_0715_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1118_  (.A(\u_adc_decim/_0696_ ),
    .B(\u_adc_decim/_0715_ ),
    .Y(\u_adc_decim/_0716_ ));
 sky130_fd_sc_hd__maj3_1 \u_adc_decim/_1119_  (.A(\u_adc_decim/int2[10] ),
    .B(\u_adc_decim/net214 ),
    .C(\u_adc_decim/_0716_ ),
    .X(\u_adc_decim/_0717_ ));
 sky130_fd_sc_hd__maj3_2 \u_adc_decim/_1120_  (.A(\u_adc_decim/int2[11] ),
    .B(\u_adc_decim/int3[11] ),
    .C(\u_adc_decim/_0717_ ),
    .X(\u_adc_decim/_0718_ ));
 sky130_fd_sc_hd__maj3_1 \u_adc_decim/_1121_  (.A(\u_adc_decim/int2[12] ),
    .B(\u_adc_decim/int3[12] ),
    .C(\u_adc_decim/_0718_ ),
    .X(\u_adc_decim/_0719_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1122_  (.A(\u_adc_decim/int2[13] ),
    .B(\u_adc_decim/int3[13] ),
    .X(\u_adc_decim/_0720_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1123_  (.A(\u_adc_decim/_0719_ ),
    .B(\u_adc_decim/_0720_ ),
    .Y(\u_adc_decim/_0721_ ));
 sky130_fd_sc_hd__lpflow_inputiso1p_1 \u_adc_decim/_1124_  (.A(\u_adc_decim/_0667_ ),
    .SLEEP(\u_adc_decim/_0721_ ),
    .X(\u_adc_decim/_0722_ ));
 sky130_fd_sc_hd__or3_1 \u_adc_decim/_1125_  (.A(\u_adc_decim/_0667_ ),
    .B(\u_adc_decim/_0693_ ),
    .C(\u_adc_decim/_0721_ ),
    .X(\u_adc_decim/_0723_ ));
 sky130_fd_sc_hd__or3_1 \u_adc_decim/_1126_  (.A(\u_adc_decim/_0690_ ),
    .B(\u_adc_decim/_0692_ ),
    .C(\u_adc_decim/_0723_ ),
    .X(\u_adc_decim/_0724_ ));
 sky130_fd_sc_hd__clkinv_1 \u_adc_decim/_1127_  (.A(\u_adc_decim/comb1_r[13] ),
    .Y(\u_adc_decim/_0506_ ));
 sky130_fd_sc_hd__lpflow_inputiso1p_1 \u_adc_decim/_1128_  (.A(\u_adc_decim/_0689_ ),
    .SLEEP(\u_adc_decim/_0724_ ),
    .X(\u_adc_decim/_0725_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1129_  (.A(\u_adc_decim/_0688_ ),
    .B(\u_adc_decim/net156 ),
    .Y(\u_adc_decim/_0726_ ));
 sky130_fd_sc_hd__nor3_1 \u_adc_decim/_1130_  (.A(\u_adc_decim/_0687_ ),
    .B(\u_adc_decim/_0688_ ),
    .C(\u_adc_decim/net156 ),
    .Y(\u_adc_decim/_0727_ ));
 sky130_fd_sc_hd__nor4_1 \u_adc_decim/_1131_  (.A(\u_adc_decim/_0686_ ),
    .B(\u_adc_decim/_0687_ ),
    .C(\u_adc_decim/_0688_ ),
    .D(\u_adc_decim/_0725_ ),
    .Y(\u_adc_decim/_0728_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1132_  (.A(\u_adc_decim/int2[22] ),
    .B(\u_adc_decim/int3[22] ),
    .Y(\u_adc_decim/_0729_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1133_  (.A(\u_adc_decim/_0682_ ),
    .B(\u_adc_decim/_0729_ ),
    .Y(\u_adc_decim/_0730_ ));
 sky130_fd_sc_hd__nand2b_2 \u_adc_decim/_1134_  (.A_N(\u_adc_decim/_0730_ ),
    .B(\u_adc_decim/_0728_ ),
    .Y(\u_adc_decim/_0731_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1135_  (.A(\u_adc_decim/_0684_ ),
    .B(\u_adc_decim/_0731_ ),
    .Y(\u_adc_decim/_0732_ ));
 sky130_fd_sc_hd__maj3_1 \u_adc_decim/_1136_  (.A(\u_adc_decim/int2[23] ),
    .B(\u_adc_decim/int3[23] ),
    .C(\u_adc_decim/_0683_ ),
    .X(\u_adc_decim/_0733_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1137_  (.A(\u_adc_decim/int3[24] ),
    .B(\u_adc_decim/int2[24] ),
    .X(\u_adc_decim/_0734_ ));
 sky130_fd_sc_hd__clkinv_1 \u_adc_decim/_1138_  (.A(\u_adc_decim/comb1_r[16] ),
    .Y(\u_adc_decim/_0507_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1139_  (.A(\u_adc_decim/_0733_ ),
    .B(\u_adc_decim/_0734_ ),
    .Y(\u_adc_decim/_0735_ ));
 sky130_fd_sc_hd__o21ai_0 \u_adc_decim/_1140_  (.A1(\u_adc_decim/_0732_ ),
    .A2(\u_adc_decim/_0735_ ),
    .B1(adc_en),
    .Y(\u_adc_decim/_0736_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1141_  (.A1(\u_adc_decim/_0732_ ),
    .A2(\u_adc_decim/_0735_ ),
    .B1(\u_adc_decim/_0736_ ),
    .Y(\u_adc_decim/_0737_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1142_  (.A(\u_adc_decim/_0659_ ),
    .B(\u_adc_decim/_0737_ ),
    .Y(\u_adc_decim/_0219_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1143_  (.A(\u_adc_decim/comb1_r[22] ),
    .B(\u_adc_decim/diff2_d[22] ),
    .Y(\u_adc_decim/_0738_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1144_  (.A(\u_adc_decim/comb1_r[20] ),
    .B(\u_adc_decim/diff2_d[20] ),
    .X(\u_adc_decim/_0739_ ));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 \u_adc_decim/_1145_  (.A(\u_adc_decim/comb1_r[19] ),
    .SLEEP(\u_adc_decim/diff2_d[19] ),
    .X(\u_adc_decim/_0740_ ));
 sky130_fd_sc_hd__nand2b_1 \u_adc_decim/_1146_  (.A_N(\u_adc_decim/comb1_r[19] ),
    .B(\u_adc_decim/diff2_d[19] ),
    .Y(\u_adc_decim/_0741_ ));
 sky130_fd_sc_hd__nand2b_1 \u_adc_decim/_1147_  (.A_N(\u_adc_decim/diff2_d[18] ),
    .B(\u_adc_decim/comb1_r[18] ),
    .Y(\u_adc_decim/_0742_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1148_  (.A(\u_adc_decim/comb1_r[18] ),
    .B(\u_adc_decim/diff2_d[18] ),
    .X(\u_adc_decim/_0743_ ));
 sky130_fd_sc_hd__clkinv_1 \u_adc_decim/_1149_  (.A(\u_adc_decim/comb1_r[17] ),
    .Y(\u_adc_decim/_0508_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1150_  (.A(\u_adc_decim/comb1_r[16] ),
    .B(\u_adc_decim/diff2_d[16] ),
    .X(\u_adc_decim/_0744_ ));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 \u_adc_decim/_1151_  (.A(\u_adc_decim/comb1_r[15] ),
    .SLEEP(\u_adc_decim/diff2_d[15] ),
    .X(\u_adc_decim/_0745_ ));
 sky130_fd_sc_hd__nand2b_1 \u_adc_decim/_1152_  (.A_N(\u_adc_decim/comb1_r[15] ),
    .B(\u_adc_decim/diff2_d[15] ),
    .Y(\u_adc_decim/_0746_ ));
 sky130_fd_sc_hd__nand2b_1 \u_adc_decim/_1153_  (.A_N(\u_adc_decim/diff2_d[14] ),
    .B(\u_adc_decim/comb1_r[14] ),
    .Y(\u_adc_decim/_0747_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1154_  (.A(\u_adc_decim/comb1_r[14] ),
    .B(\u_adc_decim/diff2_d[14] ),
    .X(\u_adc_decim/_0748_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1155_  (.A(\u_adc_decim/diff2_d[12] ),
    .B(\u_adc_decim/comb1_r[12] ),
    .X(\u_adc_decim/_0749_ ));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 \u_adc_decim/_1156_  (.A(\u_adc_decim/comb1_r[11] ),
    .SLEEP(\u_adc_decim/diff2_d[11] ),
    .X(\u_adc_decim/_0750_ ));
 sky130_fd_sc_hd__nand2b_1 \u_adc_decim/_1157_  (.A_N(\u_adc_decim/comb1_r[11] ),
    .B(\u_adc_decim/diff2_d[11] ),
    .Y(\u_adc_decim/_0751_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1158_  (.A(\u_adc_decim/comb1_r[10] ),
    .B(\u_adc_decim/diff2_d[10] ),
    .Y(\u_adc_decim/_0752_ ));
 sky130_fd_sc_hd__nand2b_1 \u_adc_decim/_1159_  (.A_N(\u_adc_decim/diff2_d[9] ),
    .B(\u_adc_decim/comb1_r[9] ),
    .Y(\u_adc_decim/_0753_ ));
 sky130_fd_sc_hd__clkinv_1 \u_adc_decim/_1160_  (.A(\u_adc_decim/comb1_r[20] ),
    .Y(\u_adc_decim/_0509_ ));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 \u_adc_decim/_1161_  (.A(\u_adc_decim/diff2_d[9] ),
    .SLEEP(\u_adc_decim/comb1_r[9] ),
    .X(\u_adc_decim/_0754_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1162_  (.A(\u_adc_decim/comb1_r[8] ),
    .B(\u_adc_decim/diff2_d[8] ),
    .X(\u_adc_decim/_0755_ ));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 \u_adc_decim/_1163_  (.A(\u_adc_decim/comb1_r[7] ),
    .SLEEP(\u_adc_decim/diff2_d[7] ),
    .X(\u_adc_decim/_0756_ ));
 sky130_fd_sc_hd__nand2b_1 \u_adc_decim/_1164_  (.A_N(\u_adc_decim/comb1_r[7] ),
    .B(\u_adc_decim/diff2_d[7] ),
    .Y(\u_adc_decim/_0757_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1165_  (.A(\u_adc_decim/comb1_r[6] ),
    .B(\u_adc_decim/diff2_d[6] ),
    .Y(\u_adc_decim/_0758_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1166_  (.A(\u_adc_decim/comb1_r[4] ),
    .B(\u_adc_decim/diff2_d[4] ),
    .Y(\u_adc_decim/_0759_ ));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 \u_adc_decim/_1167_  (.A(\u_adc_decim/comb1_r[3] ),
    .SLEEP(\u_adc_decim/diff2_d[3] ),
    .X(\u_adc_decim/_0760_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1168_  (.A(\u_adc_decim/comb1_r[3] ),
    .B(\u_adc_decim/_0533_ ),
    .Y(\u_adc_decim/_0761_ ));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 \u_adc_decim/_1169_  (.A(\u_adc_decim/diff2_d[0] ),
    .SLEEP(\u_adc_decim/comb1_r[0] ),
    .X(\u_adc_decim/_0762_ ));
 sky130_fd_sc_hd__xor2_2 \u_adc_decim/_1170_  (.A(\u_adc_decim/diff2_d[1] ),
    .B(\u_adc_decim/comb1_r[1] ),
    .X(\u_adc_decim/_0763_ ));
 sky130_fd_sc_hd__clkinv_1 \u_adc_decim/_1171_  (.A(\u_adc_decim/comb1_r[21] ),
    .Y(\u_adc_decim/_0510_ ));
 sky130_fd_sc_hd__lpflow_inputiso1p_1 \u_adc_decim/_1172_  (.A(\u_adc_decim/_0762_ ),
    .SLEEP(\u_adc_decim/_0763_ ),
    .X(\u_adc_decim/_0764_ ));
 sky130_fd_sc_hd__o21ai_2 \u_adc_decim/_1173_  (.A1(\u_adc_decim/_0503_ ),
    .A2(\u_adc_decim/net212 ),
    .B1(\u_adc_decim/_0764_ ),
    .Y(\u_adc_decim/_0765_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1174_  (.A(\u_adc_decim/net238 ),
    .B(\u_adc_decim/net211 ),
    .Y(\u_adc_decim/_0766_ ));
 sky130_fd_sc_hd__maj3_4 \u_adc_decim/_1175_  (.A(\u_adc_decim/comb1_r[2] ),
    .B(\u_adc_decim/_0765_ ),
    .C(\u_adc_decim/_0532_ ),
    .X(\u_adc_decim/_0767_ ));
 sky130_fd_sc_hd__nor2_8 \u_adc_decim/_1176_  (.A(\u_adc_decim/_0760_ ),
    .B(\u_adc_decim/_0767_ ),
    .Y(\u_adc_decim/_0768_ ));
 sky130_fd_sc_hd__nor2_8 \u_adc_decim/_1177_  (.A(\u_adc_decim/_0761_ ),
    .B(\u_adc_decim/_0768_ ),
    .Y(\u_adc_decim/_0769_ ));
 sky130_fd_sc_hd__maj3_4 \u_adc_decim/_1178_  (.A(\u_adc_decim/comb1_r[4] ),
    .B(\u_adc_decim/_0769_ ),
    .C(\u_adc_decim/_0534_ ),
    .X(\u_adc_decim/_0770_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1179_  (.A(\u_adc_decim/comb1_r[5] ),
    .B(\u_adc_decim/diff2_d[5] ),
    .Y(\u_adc_decim/_0771_ ));
 sky130_fd_sc_hd__maj3_4 \u_adc_decim/_1180_  (.A(\u_adc_decim/comb1_r[5] ),
    .B(\u_adc_decim/_0770_ ),
    .C(\u_adc_decim/_0535_ ),
    .X(\u_adc_decim/_0772_ ));
 sky130_fd_sc_hd__maj3_4 \u_adc_decim/_1181_  (.A(\u_adc_decim/comb1_r[6] ),
    .B(\u_adc_decim/_0772_ ),
    .C(\u_adc_decim/_0536_ ),
    .X(\u_adc_decim/_0773_ ));
 sky130_fd_sc_hd__clkinv_1 \u_adc_decim/_1182_  (.A(\u_adc_decim/diff3_d[3] ),
    .Y(\u_adc_decim/_0484_ ));
 sky130_fd_sc_hd__clkinv_1 \u_adc_decim/_1183_  (.A(\u_adc_decim/int2[14] ),
    .Y(\u_adc_decim/_0511_ ));
 sky130_fd_sc_hd__o21ai_4 \u_adc_decim/_1184_  (.A1(\u_adc_decim/_0773_ ),
    .A2(\u_adc_decim/_0756_ ),
    .B1(\u_adc_decim/_0757_ ),
    .Y(\u_adc_decim/_0774_ ));
 sky130_fd_sc_hd__maj3_4 \u_adc_decim/_1185_  (.A(\u_adc_decim/_0504_ ),
    .B(\u_adc_decim/_0774_ ),
    .C(\u_adc_decim/diff2_d[8] ),
    .X(\u_adc_decim/_0775_ ));
 sky130_fd_sc_hd__a21oi_4 \u_adc_decim/_1186_  (.A1(\u_adc_decim/_0775_ ),
    .A2(\u_adc_decim/_0753_ ),
    .B1(\u_adc_decim/_0754_ ),
    .Y(\u_adc_decim/_0776_ ));
 sky130_fd_sc_hd__maj3_4 \u_adc_decim/_1187_  (.A(\u_adc_decim/comb1_r[10] ),
    .B(\u_adc_decim/_0776_ ),
    .C(\u_adc_decim/_0537_ ),
    .X(\u_adc_decim/_0777_ ));
 sky130_fd_sc_hd__o21ai_4 \u_adc_decim/_1188_  (.A1(\u_adc_decim/_0750_ ),
    .A2(\u_adc_decim/_0777_ ),
    .B1(\u_adc_decim/_0751_ ),
    .Y(\u_adc_decim/_0778_ ));
 sky130_fd_sc_hd__maj3_4 \u_adc_decim/_1189_  (.A(\u_adc_decim/diff2_d[12] ),
    .B(\u_adc_decim/_0778_ ),
    .C(\u_adc_decim/_0505_ ),
    .X(\u_adc_decim/_0779_ ));
 sky130_fd_sc_hd__maj3_4 \u_adc_decim/_1190_  (.A(\u_adc_decim/_0506_ ),
    .B(\u_adc_decim/_0779_ ),
    .C(\u_adc_decim/diff2_d[13] ),
    .X(\u_adc_decim/_0780_ ));
 sky130_fd_sc_hd__o21ai_4 \u_adc_decim/_1191_  (.A1(\u_adc_decim/_0748_ ),
    .A2(\u_adc_decim/_0780_ ),
    .B1(\u_adc_decim/_0747_ ),
    .Y(\u_adc_decim/_0781_ ));
 sky130_fd_sc_hd__o21ai_4 \u_adc_decim/_1192_  (.A1(\u_adc_decim/_0745_ ),
    .A2(\u_adc_decim/_0781_ ),
    .B1(\u_adc_decim/_0746_ ),
    .Y(\u_adc_decim/_0782_ ));
 sky130_fd_sc_hd__maj3_4 \u_adc_decim/_1193_  (.A(\u_adc_decim/_0507_ ),
    .B(\u_adc_decim/_0782_ ),
    .C(\u_adc_decim/diff2_d[16] ),
    .X(\u_adc_decim/_0783_ ));
 sky130_fd_sc_hd__clkinv_1 \u_adc_decim/_1194_  (.A(\u_adc_decim/int2[15] ),
    .Y(\u_adc_decim/_0512_ ));
 sky130_fd_sc_hd__maj3_4 \u_adc_decim/_1195_  (.A(\u_adc_decim/_0508_ ),
    .B(\u_adc_decim/_0783_ ),
    .C(\u_adc_decim/diff2_d[17] ),
    .X(\u_adc_decim/_0784_ ));
 sky130_fd_sc_hd__o21ai_4 \u_adc_decim/_1196_  (.A1(\u_adc_decim/_0743_ ),
    .A2(\u_adc_decim/_0784_ ),
    .B1(\u_adc_decim/_0742_ ),
    .Y(\u_adc_decim/_0785_ ));
 sky130_fd_sc_hd__o21ai_2 \u_adc_decim/_1197_  (.A1(\u_adc_decim/_0740_ ),
    .A2(\u_adc_decim/_0785_ ),
    .B1(\u_adc_decim/_0741_ ),
    .Y(\u_adc_decim/_0786_ ));
 sky130_fd_sc_hd__maj3_4 \u_adc_decim/_1198_  (.A(\u_adc_decim/_0509_ ),
    .B(\u_adc_decim/_0786_ ),
    .C(\u_adc_decim/diff2_d[20] ),
    .X(\u_adc_decim/_0787_ ));
 sky130_fd_sc_hd__a21o_4 \u_adc_decim/_1199_  (.A1(\u_adc_decim/_0510_ ),
    .A2(\u_adc_decim/diff2_d[21] ),
    .B1(\u_adc_decim/_0787_ ),
    .X(\u_adc_decim/_0788_ ));
 sky130_fd_sc_hd__o21ai_4 \u_adc_decim/_1200_  (.A1(\u_adc_decim/_0510_ ),
    .A2(\u_adc_decim/diff2_d[21] ),
    .B1(\u_adc_decim/_0788_ ),
    .Y(\u_adc_decim/_0789_ ));
 sky130_fd_sc_hd__maj3_4 \u_adc_decim/_1201_  (.A(\u_adc_decim/comb1_r[22] ),
    .B(\u_adc_decim/_0789_ ),
    .C(\u_adc_decim/_0538_ ),
    .X(\u_adc_decim/_0790_ ));
 sky130_fd_sc_hd__maj3_2 \u_adc_decim/_1202_  (.A(\u_adc_decim/comb1_r[23] ),
    .B(\u_adc_decim/_0790_ ),
    .C(\u_adc_decim/_0539_ ),
    .X(\u_adc_decim/_0791_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1203_  (.A(\u_adc_decim/comb1_r[24] ),
    .B(\u_adc_decim/diff2_d[24] ),
    .Y(\u_adc_decim/_0792_ ));
 sky130_fd_sc_hd__xnor2_2 \u_adc_decim/_1204_  (.A(\u_adc_decim/_0792_ ),
    .B(\u_adc_decim/_0791_ ),
    .Y(\u_adc_decim/_0793_ ));
 sky130_fd_sc_hd__clkinv_1 \u_adc_decim/_1205_  (.A(\u_adc_decim/int2[21] ),
    .Y(\u_adc_decim/_0513_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1206_  (.A(\u_adc_decim/comb2_r[24] ),
    .B(\u_adc_decim/strobe_d1 ),
    .Y(\u_adc_decim/_0794_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1207_  (.A1(\u_adc_decim/strobe_d1 ),
    .A2(\u_adc_decim/_0793_ ),
    .B1(\u_adc_decim/_0794_ ),
    .Y(\u_adc_decim/_0218_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1208_  (.A(\u_adc_decim/int3[24] ),
    .B(\u_adc_decim/_0000_ ),
    .Y(\u_adc_decim/_0795_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1209_  (.A(\u_adc_decim/diff1_d[24] ),
    .B(\u_adc_decim/net191 ),
    .Y(\u_adc_decim/_0796_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1210_  (.A(\u_adc_decim/_0795_ ),
    .B(\u_adc_decim/_0796_ ),
    .Y(\u_adc_decim/_0217_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1211_  (.A(\u_adc_decim/int2[23] ),
    .B(\u_adc_decim/int1[23] ),
    .X(\u_adc_decim/_0797_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1212_  (.A(\u_adc_decim/int2[21] ),
    .B(\u_adc_decim/int1[21] ),
    .Y(\u_adc_decim/_0798_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1213_  (.A(\u_adc_decim/int2[20] ),
    .B(\u_adc_decim/int1[20] ),
    .Y(\u_adc_decim/_0799_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1214_  (.A(\u_adc_decim/int2[20] ),
    .B(\u_adc_decim/int1[20] ),
    .Y(\u_adc_decim/_0800_ ));
 sky130_fd_sc_hd__and2_0 \u_adc_decim/_1215_  (.A(\u_adc_decim/int2[19] ),
    .B(\u_adc_decim/int1[19] ),
    .X(\u_adc_decim/_0801_ ));
 sky130_fd_sc_hd__clkinv_1 \u_adc_decim/_1216_  (.A(\u_adc_decim/net223 ),
    .Y(\u_adc_decim/_0514_ ));
 sky130_fd_sc_hd__lpflow_inputiso1p_1 \u_adc_decim/_1217_  (.A(\u_adc_decim/int2[19] ),
    .SLEEP(\u_adc_decim/int1[19] ),
    .X(\u_adc_decim/_0802_ ));
 sky130_fd_sc_hd__nand2b_1 \u_adc_decim/_1218_  (.A_N(\u_adc_decim/_0801_ ),
    .B(\u_adc_decim/_0802_ ),
    .Y(\u_adc_decim/_0803_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1219_  (.A(\u_adc_decim/int2[17] ),
    .B(\u_adc_decim/int1[17] ),
    .X(\u_adc_decim/_0804_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1220_  (.A(\u_adc_decim/int2[15] ),
    .B(\u_adc_decim/int1[15] ),
    .Y(\u_adc_decim/_0805_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1221_  (.A(\u_adc_decim/int2[13] ),
    .B(\u_adc_decim/int1[13] ),
    .Y(\u_adc_decim/_0806_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1222_  (.A(\u_adc_decim/int2[14] ),
    .B(\u_adc_decim/int1[14] ),
    .Y(\u_adc_decim/_0807_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1223_  (.A(\u_adc_decim/_0806_ ),
    .B(\u_adc_decim/_0807_ ),
    .Y(\u_adc_decim/_0808_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1224_  (.A1(\u_adc_decim/int2[14] ),
    .A2(\u_adc_decim/int1[14] ),
    .B1(\u_adc_decim/_0808_ ),
    .Y(\u_adc_decim/_0809_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1225_  (.A(\u_adc_decim/int2[15] ),
    .B(\u_adc_decim/int1[15] ),
    .Y(\u_adc_decim/_0810_ ));
 sky130_fd_sc_hd__o21ai_0 \u_adc_decim/_1226_  (.A1(\u_adc_decim/_0809_ ),
    .A2(\u_adc_decim/_0810_ ),
    .B1(\u_adc_decim/_0805_ ),
    .Y(\u_adc_decim/_0811_ ));
 sky130_fd_sc_hd__clkinv_1 \u_adc_decim/_1227_  (.A(\u_adc_decim/int3[4] ),
    .Y(\u_adc_decim/_0515_ ));
 sky130_fd_sc_hd__maj3_1 \u_adc_decim/_1228_  (.A(\u_adc_decim/int2[16] ),
    .B(\u_adc_decim/int1[16] ),
    .C(\u_adc_decim/_0811_ ),
    .X(\u_adc_decim/_0812_ ));
 sky130_fd_sc_hd__maj3_1 \u_adc_decim/_1229_  (.A(\u_adc_decim/int2[17] ),
    .B(\u_adc_decim/int1[17] ),
    .C(\u_adc_decim/_0812_ ),
    .X(\u_adc_decim/_0813_ ));
 sky130_fd_sc_hd__maj3_1 \u_adc_decim/_1230_  (.A(\u_adc_decim/int2[18] ),
    .B(\u_adc_decim/int1[18] ),
    .C(\u_adc_decim/_0813_ ),
    .X(\u_adc_decim/_0814_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1231_  (.A1(\u_adc_decim/_0802_ ),
    .A2(\u_adc_decim/_0814_ ),
    .B1(\u_adc_decim/_0801_ ),
    .Y(\u_adc_decim/_0815_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1232_  (.A1(\u_adc_decim/_0799_ ),
    .A2(\u_adc_decim/_0815_ ),
    .B1(\u_adc_decim/_0800_ ),
    .Y(\u_adc_decim/_0816_ ));
 sky130_fd_sc_hd__maj3_1 \u_adc_decim/_1233_  (.A(\u_adc_decim/int2[21] ),
    .B(\u_adc_decim/int1[21] ),
    .C(\u_adc_decim/_0816_ ),
    .X(\u_adc_decim/_0817_ ));
 sky130_fd_sc_hd__maj3_1 \u_adc_decim/_1234_  (.A(\u_adc_decim/int2[22] ),
    .B(\u_adc_decim/int1[22] ),
    .C(\u_adc_decim/_0817_ ),
    .X(\u_adc_decim/_0818_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1235_  (.A(\u_adc_decim/_0797_ ),
    .B(\u_adc_decim/_0818_ ),
    .Y(\u_adc_decim/_0819_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1236_  (.A(\u_adc_decim/_0798_ ),
    .B(\u_adc_decim/_0816_ ),
    .Y(\u_adc_decim/_0820_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1237_  (.A(\u_adc_decim/_0803_ ),
    .B(\u_adc_decim/_0814_ ),
    .Y(\u_adc_decim/_0821_ ));
 sky130_fd_sc_hd__clkinv_1 \u_adc_decim/_1238_  (.A(\u_adc_decim/int3[6] ),
    .Y(\u_adc_decim/_0516_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1239_  (.A(\u_adc_decim/_0804_ ),
    .B(\u_adc_decim/_0812_ ),
    .Y(\u_adc_decim/_0822_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1240_  (.A(\u_adc_decim/_0809_ ),
    .B(\u_adc_decim/_0810_ ),
    .Y(\u_adc_decim/_0823_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1241_  (.A(\u_adc_decim/int2[12] ),
    .B(\u_adc_decim/int1[12] ),
    .X(\u_adc_decim/_0824_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1242_  (.A(\u_adc_decim/int2[10] ),
    .B(\u_adc_decim/int1[10] ),
    .X(\u_adc_decim/_0825_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1243_  (.A(\u_adc_decim/int2[4] ),
    .B(\u_adc_decim/int1[4] ),
    .X(\u_adc_decim/_0826_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1244_  (.A(\u_adc_decim/net235 ),
    .B(\u_adc_decim/net209 ),
    .Y(\u_adc_decim/_0827_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1245_  (.A(\u_adc_decim/int2[0] ),
    .B(\u_adc_decim/int1[0] ),
    .Y(\u_adc_decim/_0828_ ));
 sky130_fd_sc_hd__xnor2_4 \u_adc_decim/_1246_  (.A(\u_adc_decim/net272 ),
    .B(\u_adc_decim/int1[1] ),
    .Y(\u_adc_decim/_0829_ ));
 sky130_fd_sc_hd__o21ai_2 \u_adc_decim/_1247_  (.A1(\u_adc_decim/_0828_ ),
    .A2(\u_adc_decim/_0829_ ),
    .B1(\u_adc_decim/_0827_ ),
    .Y(\u_adc_decim/_0830_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1248_  (.A(\u_adc_decim/net234 ),
    .B(\u_adc_decim/net207 ),
    .X(\u_adc_decim/_0831_ ));
 sky130_fd_sc_hd__clkinv_1 \u_adc_decim/_1249_  (.A(\u_adc_decim/int3[8] ),
    .Y(\u_adc_decim/_0517_ ));
 sky130_fd_sc_hd__maj3_2 \u_adc_decim/_1250_  (.A(\u_adc_decim/int2[2] ),
    .B(\u_adc_decim/int1[2] ),
    .C(\u_adc_decim/_0830_ ),
    .X(\u_adc_decim/_0832_ ));
 sky130_fd_sc_hd__maj3_2 \u_adc_decim/_1251_  (.A(\u_adc_decim/int2[3] ),
    .B(\u_adc_decim/_0832_ ),
    .C(\u_adc_decim/int1[3] ),
    .X(\u_adc_decim/_0833_ ));
 sky130_fd_sc_hd__maj3_2 \u_adc_decim/_1252_  (.A(\u_adc_decim/int2[4] ),
    .B(\u_adc_decim/_0833_ ),
    .C(\u_adc_decim/int1[4] ),
    .X(\u_adc_decim/_0834_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1253_  (.A(\u_adc_decim/int2[5] ),
    .B(\u_adc_decim/int1[5] ),
    .X(\u_adc_decim/_0835_ ));
 sky130_fd_sc_hd__maj3_2 \u_adc_decim/_1254_  (.A(\u_adc_decim/int2[5] ),
    .B(\u_adc_decim/int1[5] ),
    .C(\u_adc_decim/_0834_ ),
    .X(\u_adc_decim/_0836_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1255_  (.A(\u_adc_decim/int2[6] ),
    .B(\u_adc_decim/int1[6] ),
    .X(\u_adc_decim/_0837_ ));
 sky130_fd_sc_hd__maj3_2 \u_adc_decim/_1256_  (.A(\u_adc_decim/int2[6] ),
    .B(\u_adc_decim/_0836_ ),
    .C(\u_adc_decim/int1[6] ),
    .X(\u_adc_decim/_0838_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1257_  (.A(\u_adc_decim/int2[7] ),
    .B(\u_adc_decim/int1[7] ),
    .X(\u_adc_decim/_0839_ ));
 sky130_fd_sc_hd__maj3_2 \u_adc_decim/_1258_  (.A(\u_adc_decim/int2[7] ),
    .B(\u_adc_decim/int1[7] ),
    .C(\u_adc_decim/_0838_ ),
    .X(\u_adc_decim/_0840_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1259_  (.A(\u_adc_decim/int2[8] ),
    .B(\u_adc_decim/int1[8] ),
    .X(\u_adc_decim/_0841_ ));
 sky130_fd_sc_hd__clkinv_1 \u_adc_decim/_1260_  (.A(\u_adc_decim/int3[10] ),
    .Y(\u_adc_decim/_0518_ ));
 sky130_fd_sc_hd__maj3_2 \u_adc_decim/_1261_  (.A(\u_adc_decim/int2[8] ),
    .B(\u_adc_decim/int1[8] ),
    .C(\u_adc_decim/_0840_ ),
    .X(\u_adc_decim/_0842_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1262_  (.A(\u_adc_decim/int2[9] ),
    .B(\u_adc_decim/int1[9] ),
    .X(\u_adc_decim/_0843_ ));
 sky130_fd_sc_hd__maj3_2 \u_adc_decim/_1263_  (.A(\u_adc_decim/int2[9] ),
    .B(\u_adc_decim/int1[9] ),
    .C(\u_adc_decim/_0842_ ),
    .X(\u_adc_decim/_0844_ ));
 sky130_fd_sc_hd__maj3_2 \u_adc_decim/_1264_  (.A(\u_adc_decim/int2[10] ),
    .B(\u_adc_decim/int1[10] ),
    .C(\u_adc_decim/_0844_ ),
    .X(\u_adc_decim/_0845_ ));
 sky130_fd_sc_hd__maj3_2 \u_adc_decim/_1265_  (.A(\u_adc_decim/int2[11] ),
    .B(\u_adc_decim/int1[11] ),
    .C(\u_adc_decim/_0845_ ),
    .X(\u_adc_decim/_0846_ ));
 sky130_fd_sc_hd__maj3_2 \u_adc_decim/_1266_  (.A(\u_adc_decim/int2[12] ),
    .B(\u_adc_decim/int1[12] ),
    .C(\u_adc_decim/_0846_ ),
    .X(\u_adc_decim/_0847_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1267_  (.A(\u_adc_decim/int2[13] ),
    .B(\u_adc_decim/int1[13] ),
    .X(\u_adc_decim/_0848_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1268_  (.A(\u_adc_decim/_0847_ ),
    .B(\u_adc_decim/_0848_ ),
    .Y(\u_adc_decim/_0849_ ));
 sky130_fd_sc_hd__lpflow_inputiso1p_1 \u_adc_decim/_1269_  (.A(\u_adc_decim/_0807_ ),
    .SLEEP(\u_adc_decim/_0849_ ),
    .X(\u_adc_decim/_0850_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1270_  (.A(\u_adc_decim/int2[16] ),
    .B(\u_adc_decim/int1[16] ),
    .X(\u_adc_decim/_0851_ ));
 sky130_fd_sc_hd__clkinv_1 \u_adc_decim/_1271_  (.A(\u_adc_decim/int3[11] ),
    .Y(\u_adc_decim/_0519_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1272_  (.A(\u_adc_decim/_0811_ ),
    .B(\u_adc_decim/_0851_ ),
    .Y(\u_adc_decim/_0852_ ));
 sky130_fd_sc_hd__or3_4 \u_adc_decim/_1273_  (.A(\u_adc_decim/_0823_ ),
    .B(\u_adc_decim/_0852_ ),
    .C(\u_adc_decim/_0850_ ),
    .X(\u_adc_decim/_0853_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1274_  (.A(\u_adc_decim/int2[18] ),
    .B(\u_adc_decim/int1[18] ),
    .X(\u_adc_decim/_0854_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1275_  (.A(\u_adc_decim/_0813_ ),
    .B(\u_adc_decim/_0854_ ),
    .Y(\u_adc_decim/_0855_ ));
 sky130_fd_sc_hd__nor3_1 \u_adc_decim/_1276_  (.A(\u_adc_decim/_0822_ ),
    .B(\u_adc_decim/_0853_ ),
    .C(\u_adc_decim/_0855_ ),
    .Y(\u_adc_decim/_0856_ ));
 sky130_fd_sc_hd__and2_4 \u_adc_decim/_1277_  (.A(\u_adc_decim/_0821_ ),
    .B(\u_adc_decim/_0856_ ),
    .X(\u_adc_decim/_0857_ ));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 \u_adc_decim/_1278_  (.A(\u_adc_decim/_0799_ ),
    .SLEEP(\u_adc_decim/_0800_ ),
    .X(\u_adc_decim/_0858_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1279_  (.A(\u_adc_decim/_0815_ ),
    .B(\u_adc_decim/_0858_ ),
    .Y(\u_adc_decim/_0859_ ));
 sky130_fd_sc_hd__nand3_2 \u_adc_decim/_1280_  (.A(\u_adc_decim/_0820_ ),
    .B(\u_adc_decim/_0857_ ),
    .C(\u_adc_decim/_0859_ ),
    .Y(\u_adc_decim/_0860_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1281_  (.A(\u_adc_decim/int2[22] ),
    .B(\u_adc_decim/int1[22] ),
    .X(\u_adc_decim/_0861_ ));
 sky130_fd_sc_hd__clkinv_1 \u_adc_decim/_1282_  (.A(\u_adc_decim/int3[12] ),
    .Y(\u_adc_decim/_0520_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1283_  (.A(\u_adc_decim/_0817_ ),
    .B(\u_adc_decim/_0861_ ),
    .Y(\u_adc_decim/_0862_ ));
 sky130_fd_sc_hd__lpflow_inputiso1p_1 \u_adc_decim/_1284_  (.A(\u_adc_decim/_0860_ ),
    .SLEEP(\u_adc_decim/_0862_ ),
    .X(\u_adc_decim/_0863_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1285_  (.A(\u_adc_decim/_0819_ ),
    .B(\u_adc_decim/_0863_ ),
    .Y(\u_adc_decim/_0864_ ));
 sky130_fd_sc_hd__maj3_1 \u_adc_decim/_1286_  (.A(\u_adc_decim/int2[23] ),
    .B(\u_adc_decim/int1[23] ),
    .C(\u_adc_decim/_0818_ ),
    .X(\u_adc_decim/_0865_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1287_  (.A(\u_adc_decim/int1[24] ),
    .B(\u_adc_decim/int2[24] ),
    .Y(\u_adc_decim/_0866_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1288_  (.A(\u_adc_decim/_0865_ ),
    .B(\u_adc_decim/_0866_ ),
    .Y(\u_adc_decim/_0867_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1289_  (.A(\u_adc_decim/_0867_ ),
    .B(\u_adc_decim/_0864_ ),
    .Y(\u_adc_decim/_0868_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1290_  (.A(adc_en),
    .B(\u_adc_decim/int2[24] ),
    .Y(\u_adc_decim/_0869_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1291_  (.A1(adc_en),
    .A2(\u_adc_decim/_0868_ ),
    .B1(\u_adc_decim/_0869_ ),
    .Y(\u_adc_decim/_0216_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1292_  (.A(\u_adc_decim/osr_cnt[7] ),
    .B(\u_adc_decim/_0591_ ),
    .Y(\u_adc_decim/_0870_ ));
 sky130_fd_sc_hd__clkinv_1 \u_adc_decim/_1293_  (.A(\u_adc_decim/comb2_r[4] ),
    .Y(\u_adc_decim/_0485_ ));
 sky130_fd_sc_hd__clkinv_1 \u_adc_decim/_1294_  (.A(\u_adc_decim/int3[13] ),
    .Y(\u_adc_decim/_0521_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1295_  (.A(\u_adc_decim/_0000_ ),
    .B(\u_adc_decim/_0870_ ),
    .Y(\u_adc_decim/_0215_ ));
 sky130_fd_sc_hd__mux2_1 \u_adc_decim/_1296_  (.A0(\u_adc_decim/diff3_d[0] ),
    .A1(\u_adc_decim/net231 ),
    .S(\u_adc_decim/strobe_d2 ),
    .X(\u_adc_decim/_0214_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1297_  (.A(\u_adc_decim/strobe_d2 ),
    .B(\u_adc_decim/net230 ),
    .Y(\u_adc_decim/_0871_ ));
 sky130_fd_sc_hd__o21ai_0 \u_adc_decim/_1298_  (.A1(\u_adc_decim/strobe_d2 ),
    .A2(\u_adc_decim/_0482_ ),
    .B1(\u_adc_decim/_0871_ ),
    .Y(\u_adc_decim/_0213_ ));
 sky130_fd_sc_hd__mux2_1 \u_adc_decim/_1299_  (.A0(\u_adc_decim/diff3_d[2] ),
    .A1(\u_adc_decim/net229 ),
    .S(\u_adc_decim/strobe_d2 ),
    .X(\u_adc_decim/_0212_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1300_  (.A(\u_adc_decim/strobe_d2 ),
    .B(\u_adc_decim/net228 ),
    .Y(\u_adc_decim/_0872_ ));
 sky130_fd_sc_hd__o21ai_0 \u_adc_decim/_1301_  (.A1(\u_adc_decim/strobe_d2 ),
    .A2(\u_adc_decim/net199 ),
    .B1(\u_adc_decim/_0872_ ),
    .Y(\u_adc_decim/_0211_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1302_  (.A(\u_adc_decim/strobe_d2 ),
    .B(\u_adc_decim/net242 ),
    .Y(\u_adc_decim/_0873_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1303_  (.A1(\u_adc_decim/strobe_d2 ),
    .A2(\u_adc_decim/_0485_ ),
    .B1(\u_adc_decim/_0873_ ),
    .Y(\u_adc_decim/_0210_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1304_  (.A(\u_adc_decim/strobe_d2 ),
    .B(\u_adc_decim/diff3_d[5] ),
    .Y(\u_adc_decim/_0874_ ));
 sky130_fd_sc_hd__clkinv_1 \u_adc_decim/_1305_  (.A(\u_adc_decim/int3[14] ),
    .Y(\u_adc_decim/_0522_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1306_  (.A1(\u_adc_decim/strobe_d2 ),
    .A2(\u_adc_decim/_0486_ ),
    .B1(\u_adc_decim/_0874_ ),
    .Y(\u_adc_decim/_0209_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1307_  (.A(\u_adc_decim/strobe_d2 ),
    .B(\u_adc_decim/net241 ),
    .Y(\u_adc_decim/_0875_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1308_  (.A1(\u_adc_decim/strobe_d2 ),
    .A2(\u_adc_decim/_0487_ ),
    .B1(\u_adc_decim/_0875_ ),
    .Y(\u_adc_decim/_0208_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1309_  (.A(\u_adc_decim/net243 ),
    .B(\u_adc_decim/net227 ),
    .Y(\u_adc_decim/_0876_ ));
 sky130_fd_sc_hd__o21ai_0 \u_adc_decim/_1310_  (.A1(\u_adc_decim/net243 ),
    .A2(\u_adc_decim/_0488_ ),
    .B1(\u_adc_decim/_0876_ ),
    .Y(\u_adc_decim/_0207_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1311_  (.A(\u_adc_decim/net243 ),
    .B(\u_adc_decim/net226 ),
    .Y(\u_adc_decim/_0877_ ));
 sky130_fd_sc_hd__o21ai_0 \u_adc_decim/_1312_  (.A1(\u_adc_decim/net243 ),
    .A2(\u_adc_decim/_0489_ ),
    .B1(\u_adc_decim/_0877_ ),
    .Y(\u_adc_decim/_0206_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1313_  (.A(\u_adc_decim/net243 ),
    .B(\u_adc_decim/comb2_r[9] ),
    .Y(\u_adc_decim/_0878_ ));
 sky130_fd_sc_hd__o21ai_0 \u_adc_decim/_1314_  (.A1(\u_adc_decim/net243 ),
    .A2(\u_adc_decim/_0490_ ),
    .B1(\u_adc_decim/_0878_ ),
    .Y(\u_adc_decim/_0205_ ));
 sky130_fd_sc_hd__mux2_1 \u_adc_decim/_1315_  (.A0(\u_adc_decim/diff3_d[10] ),
    .A1(\u_adc_decim/comb2_r[10] ),
    .S(\u_adc_decim/net243 ),
    .X(\u_adc_decim/_0204_ ));
 sky130_fd_sc_hd__clkinv_1 \u_adc_decim/_1316_  (.A(\u_adc_decim/int3[15] ),
    .Y(\u_adc_decim/_0523_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1317_  (.A(\u_adc_decim/net243 ),
    .B(\u_adc_decim/diff3_d[11] ),
    .Y(\u_adc_decim/_0879_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1318_  (.A1(\u_adc_decim/net243 ),
    .A2(\u_adc_decim/_0491_ ),
    .B1(\u_adc_decim/_0879_ ),
    .Y(\u_adc_decim/_0203_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1319_  (.A(\u_adc_decim/net243 ),
    .B(\u_adc_decim/diff3_d[12] ),
    .Y(\u_adc_decim/_0880_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1320_  (.A1(\u_adc_decim/net243 ),
    .A2(\u_adc_decim/_0492_ ),
    .B1(\u_adc_decim/_0880_ ),
    .Y(\u_adc_decim/_0202_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1321_  (.A(\u_adc_decim/net243 ),
    .B(\u_adc_decim/diff3_d[13] ),
    .Y(\u_adc_decim/_0881_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1322_  (.A1(\u_adc_decim/net243 ),
    .A2(\u_adc_decim/_0493_ ),
    .B1(\u_adc_decim/_0881_ ),
    .Y(\u_adc_decim/_0201_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1323_  (.A(\u_adc_decim/net243 ),
    .B(\u_adc_decim/diff3_d[14] ),
    .Y(\u_adc_decim/_0882_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1324_  (.A1(\u_adc_decim/net243 ),
    .A2(\u_adc_decim/_0494_ ),
    .B1(\u_adc_decim/_0882_ ),
    .Y(\u_adc_decim/_0200_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1325_  (.A(\u_adc_decim/net243 ),
    .B(\u_adc_decim/diff3_d[15] ),
    .Y(\u_adc_decim/_0883_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1326_  (.A1(\u_adc_decim/net243 ),
    .A2(\u_adc_decim/_0495_ ),
    .B1(\u_adc_decim/_0883_ ),
    .Y(\u_adc_decim/_0199_ ));
 sky130_fd_sc_hd__clkinv_1 \u_adc_decim/_1327_  (.A(\u_adc_decim/diff1_d[16] ),
    .Y(\u_adc_decim/_0524_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1328_  (.A(\u_adc_decim/net243 ),
    .B(\u_adc_decim/comb2_r[16] ),
    .Y(\u_adc_decim/_0884_ ));
 sky130_fd_sc_hd__o21ai_0 \u_adc_decim/_1329_  (.A1(\u_adc_decim/net243 ),
    .A2(\u_adc_decim/_0496_ ),
    .B1(\u_adc_decim/_0884_ ),
    .Y(\u_adc_decim/_0198_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1330_  (.A(\u_adc_decim/net243 ),
    .B(\u_adc_decim/diff3_d[17] ),
    .Y(\u_adc_decim/_0885_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1331_  (.A1(\u_adc_decim/net243 ),
    .A2(\u_adc_decim/_0497_ ),
    .B1(\u_adc_decim/_0885_ ),
    .Y(\u_adc_decim/_0197_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1332_  (.A(\u_adc_decim/net243 ),
    .B(\u_adc_decim/diff3_d[18] ),
    .Y(\u_adc_decim/_0886_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1333_  (.A1(\u_adc_decim/net243 ),
    .A2(\u_adc_decim/_0498_ ),
    .B1(\u_adc_decim/_0886_ ),
    .Y(\u_adc_decim/_0196_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1334_  (.A(\u_adc_decim/net243 ),
    .B(\u_adc_decim/diff3_d[19] ),
    .Y(\u_adc_decim/_0887_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1335_  (.A1(\u_adc_decim/net243 ),
    .A2(\u_adc_decim/_0499_ ),
    .B1(\u_adc_decim/_0887_ ),
    .Y(\u_adc_decim/_0195_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1336_  (.A(\u_adc_decim/net243 ),
    .B(\u_adc_decim/diff3_d[20] ),
    .Y(\u_adc_decim/_0888_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1337_  (.A1(\u_adc_decim/net243 ),
    .A2(\u_adc_decim/_0500_ ),
    .B1(\u_adc_decim/_0888_ ),
    .Y(\u_adc_decim/_0194_ ));
 sky130_fd_sc_hd__clkinv_1 \u_adc_decim/_1338_  (.A(\u_adc_decim/int3[17] ),
    .Y(\u_adc_decim/_0525_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1339_  (.A(\u_adc_decim/net243 ),
    .B(\u_adc_decim/diff3_d[21] ),
    .Y(\u_adc_decim/_0889_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1340_  (.A1(\u_adc_decim/net243 ),
    .A2(\u_adc_decim/_0501_ ),
    .B1(\u_adc_decim/_0889_ ),
    .Y(\u_adc_decim/_0193_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1341_  (.A(\u_adc_decim/net243 ),
    .B(\u_adc_decim/diff3_d[22] ),
    .Y(\u_adc_decim/_0890_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1342_  (.A1(\u_adc_decim/net243 ),
    .A2(\u_adc_decim/_0502_ ),
    .B1(\u_adc_decim/_0890_ ),
    .Y(\u_adc_decim/_0192_ ));
 sky130_fd_sc_hd__mux2_1 \u_adc_decim/_1343_  (.A0(\u_adc_decim/diff3_d[23] ),
    .A1(\u_adc_decim/comb2_r[23] ),
    .S(\u_adc_decim/net243 ),
    .X(\u_adc_decim/_0191_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1344_  (.A(adc_en),
    .B(\u_adc_decim/osr_cnt[0] ),
    .X(\u_adc_decim/_0190_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1345_  (.A(\u_adc_decim/osr_cnt[1] ),
    .B(\u_adc_decim/_0587_ ),
    .Y(\u_adc_decim/_0189_ ));
 sky130_fd_sc_hd__a31oi_1 \u_adc_decim/_1346_  (.A1(adc_en),
    .A2(\u_adc_decim/osr_cnt[1] ),
    .A3(\u_adc_decim/osr_cnt[0] ),
    .B1(\u_adc_decim/osr_cnt[2] ),
    .Y(\u_adc_decim/_0891_ ));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 \u_adc_decim/_1347_  (.A(\u_adc_decim/_0588_ ),
    .SLEEP(\u_adc_decim/_0891_ ),
    .X(\u_adc_decim/_0188_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1348_  (.A(\u_adc_decim/osr_cnt[3] ),
    .B(\u_adc_decim/_0588_ ),
    .Y(\u_adc_decim/_0187_ ));
 sky130_fd_sc_hd__clkinv_1 \u_adc_decim/_1349_  (.A(\u_adc_decim/int3[18] ),
    .Y(\u_adc_decim/_0526_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1350_  (.A(\u_adc_decim/osr_cnt[4] ),
    .B(\u_adc_decim/_0589_ ),
    .X(\u_adc_decim/_0186_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1351_  (.A1(\u_adc_decim/osr_cnt[4] ),
    .A2(\u_adc_decim/_0589_ ),
    .B1(\u_adc_decim/osr_cnt[5] ),
    .Y(\u_adc_decim/_0892_ ));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 \u_adc_decim/_1352_  (.A(\u_adc_decim/_0590_ ),
    .SLEEP(\u_adc_decim/_0892_ ),
    .X(\u_adc_decim/_0185_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1353_  (.A(\u_adc_decim/osr_cnt[6] ),
    .B(\u_adc_decim/_0590_ ),
    .Y(\u_adc_decim/_0184_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1354_  (.A(\u_adc_decim/_0551_ ),
    .B(\u_adc_decim/net186 ),
    .Y(\u_adc_decim/_0893_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1355_  (.A(\u_adc_decim/net243 ),
    .B(adc_data[0]),
    .Y(\u_adc_decim/_0894_ ));
 sky130_fd_sc_hd__a21oi_2 \u_adc_decim/_1356_  (.A1(\u_adc_decim/net135 ),
    .A2(\u_adc_decim/_0893_ ),
    .B1(\u_adc_decim/_0894_ ),
    .Y(\u_adc_decim/_0183_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1357_  (.A(\u_adc_decim/net243 ),
    .B(adc_data[1]),
    .Y(\u_adc_decim/_0895_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1358_  (.A(\u_adc_decim/diff3_d[9] ),
    .B(\u_adc_decim/comb2_r[9] ),
    .Y(\u_adc_decim/_0896_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1359_  (.A(\u_adc_decim/net184 ),
    .B(\u_adc_decim/_0896_ ),
    .Y(\u_adc_decim/_0897_ ));
 sky130_fd_sc_hd__clkinv_1 \u_adc_decim/_1360_  (.A(\u_adc_decim/int3[19] ),
    .Y(\u_adc_decim/_0527_ ));
 sky130_fd_sc_hd__a21oi_2 \u_adc_decim/_1361_  (.A1(\u_adc_decim/net135 ),
    .A2(\u_adc_decim/_0897_ ),
    .B1(\u_adc_decim/_0895_ ),
    .Y(\u_adc_decim/_0182_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1362_  (.A(\u_adc_decim/_0550_ ),
    .B(\u_adc_decim/net182 ),
    .Y(\u_adc_decim/_0898_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1363_  (.A(\u_adc_decim/net243 ),
    .B(adc_data[2]),
    .Y(\u_adc_decim/_0899_ ));
 sky130_fd_sc_hd__a21oi_2 \u_adc_decim/_1364_  (.A1(net252),
    .A2(\u_adc_decim/_0898_ ),
    .B1(\u_adc_decim/_0899_ ),
    .Y(\u_adc_decim/_0181_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1365_  (.A(\u_adc_decim/net243 ),
    .B(adc_data[3]),
    .Y(\u_adc_decim/_0900_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1366_  (.A(\u_adc_decim/diff3_d[11] ),
    .B(\u_adc_decim/comb2_r[11] ),
    .X(\u_adc_decim/_0901_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1367_  (.A(\u_adc_decim/net178 ),
    .B(\u_adc_decim/_0901_ ),
    .Y(\u_adc_decim/_0902_ ));
 sky130_fd_sc_hd__a21oi_2 \u_adc_decim/_1368_  (.A1(\u_adc_decim/net135 ),
    .A2(\u_adc_decim/_0902_ ),
    .B1(\u_adc_decim/_0900_ ),
    .Y(\u_adc_decim/_0180_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1369_  (.A(\u_adc_decim/_0548_ ),
    .B(\u_adc_decim/net174 ),
    .Y(\u_adc_decim/_0903_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1370_  (.A(\u_adc_decim/net243 ),
    .B(adc_data[4]),
    .Y(\u_adc_decim/_0904_ ));
 sky130_fd_sc_hd__clkinv_1 \u_adc_decim/_1371_  (.A(\u_adc_decim/int3[20] ),
    .Y(\u_adc_decim/_0528_ ));
 sky130_fd_sc_hd__a21oi_2 \u_adc_decim/_1372_  (.A1(\u_adc_decim/net135 ),
    .A2(\u_adc_decim/_0903_ ),
    .B1(\u_adc_decim/_0904_ ),
    .Y(\u_adc_decim/_0179_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1373_  (.A(\u_adc_decim/net243 ),
    .B(adc_data[5]),
    .Y(\u_adc_decim/_0905_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1374_  (.A(\u_adc_decim/diff3_d[13] ),
    .B(\u_adc_decim/comb2_r[13] ),
    .X(\u_adc_decim/_0906_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1375_  (.A(\u_adc_decim/net171 ),
    .B(\u_adc_decim/_0906_ ),
    .Y(\u_adc_decim/_0907_ ));
 sky130_fd_sc_hd__a21oi_2 \u_adc_decim/_1376_  (.A1(\u_adc_decim/net135 ),
    .A2(\u_adc_decim/_0907_ ),
    .B1(\u_adc_decim/_0905_ ),
    .Y(\u_adc_decim/_0178_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1377_  (.A(\u_adc_decim/_0547_ ),
    .B(\u_adc_decim/net168 ),
    .Y(\u_adc_decim/_0908_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1378_  (.A(\u_adc_decim/net243 ),
    .B(adc_data[6]),
    .Y(\u_adc_decim/_0909_ ));
 sky130_fd_sc_hd__a21oi_2 \u_adc_decim/_1379_  (.A1(net252),
    .A2(\u_adc_decim/_0908_ ),
    .B1(\u_adc_decim/_0909_ ),
    .Y(\u_adc_decim/_0177_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1380_  (.A(\u_adc_decim/net243 ),
    .B(adc_data[7]),
    .Y(\u_adc_decim/_0910_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1381_  (.A(\u_adc_decim/diff3_d[15] ),
    .B(\u_adc_decim/comb2_r[15] ),
    .X(\u_adc_decim/_0911_ ));
 sky130_fd_sc_hd__clkinv_1 \u_adc_decim/_1382_  (.A(\u_adc_decim/int3[21] ),
    .Y(\u_adc_decim/_0529_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1383_  (.A(\u_adc_decim/net165 ),
    .B(\u_adc_decim/_0911_ ),
    .Y(\u_adc_decim/_0912_ ));
 sky130_fd_sc_hd__a21oi_2 \u_adc_decim/_1384_  (.A1(net252),
    .A2(\u_adc_decim/_0912_ ),
    .B1(\u_adc_decim/_0910_ ),
    .Y(\u_adc_decim/_0176_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1385_  (.A(\u_adc_decim/_0546_ ),
    .B(\u_adc_decim/net161 ),
    .Y(\u_adc_decim/_0913_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1386_  (.A(\u_adc_decim/net243 ),
    .B(adc_data[8]),
    .Y(\u_adc_decim/_0914_ ));
 sky130_fd_sc_hd__a21oi_2 \u_adc_decim/_1387_  (.A1(\u_adc_decim/net135 ),
    .A2(\u_adc_decim/_0913_ ),
    .B1(\u_adc_decim/_0914_ ),
    .Y(\u_adc_decim/_0175_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1388_  (.A(\u_adc_decim/net153 ),
    .B(\u_adc_decim/_0574_ ),
    .Y(\u_adc_decim/_0915_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1389_  (.A(\u_adc_decim/net243 ),
    .B(adc_data[9]),
    .Y(\u_adc_decim/_0916_ ));
 sky130_fd_sc_hd__a21oi_2 \u_adc_decim/_1390_  (.A1(net252),
    .A2(\u_adc_decim/_0915_ ),
    .B1(\u_adc_decim/_0916_ ),
    .Y(\u_adc_decim/_0174_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1391_  (.A(\u_adc_decim/_0545_ ),
    .B(\u_adc_decim/net262 ),
    .Y(\u_adc_decim/_0917_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1392_  (.A(\u_adc_decim/net243 ),
    .B(adc_data[10]),
    .Y(\u_adc_decim/_0918_ ));
 sky130_fd_sc_hd__clkinv_1 \u_adc_decim/_1393_  (.A(\u_adc_decim/int3[22] ),
    .Y(\u_adc_decim/_0530_ ));
 sky130_fd_sc_hd__a21oi_2 \u_adc_decim/_1394_  (.A1(net252),
    .A2(\u_adc_decim/_0917_ ),
    .B1(\u_adc_decim/_0918_ ),
    .Y(\u_adc_decim/_0173_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1395_  (.A(\u_adc_decim/net243 ),
    .B(adc_data[11]),
    .Y(\u_adc_decim/_0919_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1396_  (.A(\u_adc_decim/diff3_d[19] ),
    .B(\u_adc_decim/comb2_r[19] ),
    .X(\u_adc_decim/_0920_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1397_  (.A(\u_adc_decim/net150 ),
    .B(\u_adc_decim/_0920_ ),
    .Y(\u_adc_decim/_0921_ ));
 sky130_fd_sc_hd__a21oi_2 \u_adc_decim/_1398_  (.A1(\u_adc_decim/net135 ),
    .A2(\u_adc_decim/_0921_ ),
    .B1(\u_adc_decim/_0919_ ),
    .Y(\u_adc_decim/_0172_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1399_  (.A(\u_adc_decim/net243 ),
    .B(adc_data[12]),
    .Y(\u_adc_decim/_0922_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1400_  (.A(\u_adc_decim/_0544_ ),
    .B(\u_adc_decim/net147 ),
    .Y(\u_adc_decim/_0923_ ));
 sky130_fd_sc_hd__a21oi_2 \u_adc_decim/_1401_  (.A1(net252),
    .A2(\u_adc_decim/_0923_ ),
    .B1(\u_adc_decim/_0922_ ),
    .Y(\u_adc_decim/_0171_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1402_  (.A(\u_adc_decim/net243 ),
    .B(adc_data[13]),
    .Y(\u_adc_decim/_0924_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1403_  (.A(\u_adc_decim/diff3_d[21] ),
    .B(\u_adc_decim/comb2_r[21] ),
    .X(\u_adc_decim/_0925_ ));
 sky130_fd_sc_hd__clkinv_1 \u_adc_decim/_1404_  (.A(\u_adc_decim/comb2_r[5] ),
    .Y(\u_adc_decim/_0486_ ));
 sky130_fd_sc_hd__clkinv_1 \u_adc_decim/_1405_  (.A(\u_adc_decim/int3[23] ),
    .Y(\u_adc_decim/_0531_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1406_  (.A(\u_adc_decim/net144 ),
    .B(\u_adc_decim/_0925_ ),
    .Y(\u_adc_decim/_0926_ ));
 sky130_fd_sc_hd__a21oi_2 \u_adc_decim/_1407_  (.A1(\u_adc_decim/net135 ),
    .A2(\u_adc_decim/_0926_ ),
    .B1(\u_adc_decim/_0924_ ),
    .Y(\u_adc_decim/_0170_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1408_  (.A(\u_adc_decim/_0543_ ),
    .B(\u_adc_decim/net284 ),
    .Y(\u_adc_decim/_0927_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1409_  (.A(\u_adc_decim/net243 ),
    .B(adc_data[14]),
    .Y(\u_adc_decim/_0928_ ));
 sky130_fd_sc_hd__a21oi_2 \u_adc_decim/_1410_  (.A1(net252),
    .A2(\u_adc_decim/_0927_ ),
    .B1(\u_adc_decim/_0928_ ),
    .Y(\u_adc_decim/_0169_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1411_  (.A(\u_adc_decim/net233 ),
    .B(\u_adc_decim/net225 ),
    .Y(\u_adc_decim/_0929_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1412_  (.A(\u_adc_decim/net240 ),
    .B(\u_adc_decim/net191 ),
    .Y(\u_adc_decim/_0930_ ));
 sky130_fd_sc_hd__o21ai_0 \u_adc_decim/_1413_  (.A1(\u_adc_decim/net191 ),
    .A2(\u_adc_decim/_0929_ ),
    .B1(\u_adc_decim/_0930_ ),
    .Y(\u_adc_decim/_0168_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1414_  (.A(\u_adc_decim/net203 ),
    .B(\u_adc_decim/net202 ),
    .Y(\u_adc_decim/_0931_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1415_  (.A(\u_adc_decim/_0000_ ),
    .B(\u_adc_decim/_0931_ ),
    .Y(\u_adc_decim/_0932_ ));
 sky130_fd_sc_hd__clkinv_1 \u_adc_decim/_1416_  (.A(\u_adc_decim/diff2_d[2] ),
    .Y(\u_adc_decim/_0532_ ));
 sky130_fd_sc_hd__o21ai_0 \u_adc_decim/_1417_  (.A1(\u_adc_decim/net201 ),
    .A2(\u_adc_decim/_0000_ ),
    .B1(\u_adc_decim/_0932_ ),
    .Y(\u_adc_decim/_0167_ ));
 sky130_fd_sc_hd__or3_1 \u_adc_decim/_1418_  (.A(\u_adc_decim/_0610_ ),
    .B(\u_adc_decim/_0613_ ),
    .C(\u_adc_decim/_0614_ ),
    .X(\u_adc_decim/_0933_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1419_  (.A(\u_adc_decim/_0615_ ),
    .B(\u_adc_decim/_0933_ ),
    .Y(\u_adc_decim/_0934_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1420_  (.A(\u_adc_decim/net238 ),
    .B(\u_adc_decim/net191 ),
    .Y(\u_adc_decim/_0935_ ));
 sky130_fd_sc_hd__o21ai_0 \u_adc_decim/_1421_  (.A1(\u_adc_decim/net191 ),
    .A2(\u_adc_decim/_0934_ ),
    .B1(\u_adc_decim/_0935_ ),
    .Y(\u_adc_decim/_0166_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1422_  (.A(\u_adc_decim/net237 ),
    .B(\u_adc_decim/_0000_ ),
    .Y(\u_adc_decim/_0936_ ));
 sky130_fd_sc_hd__nor2b_1 \u_adc_decim/_1423_  (.A(\u_adc_decim/_0608_ ),
    .B_N(\u_adc_decim/_0609_ ),
    .Y(\u_adc_decim/_0937_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1424_  (.A(\u_adc_decim/net193 ),
    .B(\u_adc_decim/_0937_ ),
    .Y(\u_adc_decim/_0938_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1425_  (.A1(\u_adc_decim/_0000_ ),
    .A2(\u_adc_decim/_0938_ ),
    .B1(\u_adc_decim/_0936_ ),
    .Y(\u_adc_decim/_0165_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1426_  (.A(\u_adc_decim/net204 ),
    .B(\u_adc_decim/net189 ),
    .X(\u_adc_decim/_0939_ ));
 sky130_fd_sc_hd__clkinv_1 \u_adc_decim/_1427_  (.A(\u_adc_decim/diff2_d[3] ),
    .Y(\u_adc_decim/_0533_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1428_  (.A(\u_adc_decim/comb1_r[4] ),
    .B(\u_adc_decim/net190 ),
    .Y(\u_adc_decim/_0940_ ));
 sky130_fd_sc_hd__o21ai_0 \u_adc_decim/_1429_  (.A1(\u_adc_decim/net190 ),
    .A2(\u_adc_decim/_0939_ ),
    .B1(\u_adc_decim/_0940_ ),
    .Y(\u_adc_decim/_0164_ ));
 sky130_fd_sc_hd__nor2b_1 \u_adc_decim/_1430_  (.A(\u_adc_decim/_0605_ ),
    .B_N(\u_adc_decim/_0606_ ),
    .Y(\u_adc_decim/_0941_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1431_  (.A(\u_adc_decim/net278 ),
    .B(\u_adc_decim/_0941_ ),
    .Y(\u_adc_decim/_0942_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1432_  (.A(\u_adc_decim/comb1_r[5] ),
    .B(\u_adc_decim/net190 ),
    .Y(\u_adc_decim/_0943_ ));
 sky130_fd_sc_hd__o21ai_0 \u_adc_decim/_1433_  (.A1(\u_adc_decim/net190 ),
    .A2(\u_adc_decim/_0942_ ),
    .B1(\u_adc_decim/_0943_ ),
    .Y(\u_adc_decim/_0163_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1434_  (.A(\u_adc_decim/net205 ),
    .B(\u_adc_decim/net276 ),
    .X(\u_adc_decim/_0944_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1435_  (.A(\u_adc_decim/comb1_r[6] ),
    .B(\u_adc_decim/net190 ),
    .Y(\u_adc_decim/_0945_ ));
 sky130_fd_sc_hd__o21ai_0 \u_adc_decim/_1436_  (.A1(\u_adc_decim/net190 ),
    .A2(\u_adc_decim/_0944_ ),
    .B1(\u_adc_decim/_0945_ ),
    .Y(\u_adc_decim/_0162_ ));
 sky130_fd_sc_hd__nor2b_1 \u_adc_decim/_1437_  (.A(\u_adc_decim/_0602_ ),
    .B_N(\u_adc_decim/_0603_ ),
    .Y(\u_adc_decim/_0946_ ));
 sky130_fd_sc_hd__clkinv_1 \u_adc_decim/_1438_  (.A(\u_adc_decim/diff2_d[4] ),
    .Y(\u_adc_decim/_0534_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1439_  (.A(\u_adc_decim/net277 ),
    .B(\u_adc_decim/_0946_ ),
    .Y(\u_adc_decim/_0947_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1440_  (.A(\u_adc_decim/comb1_r[7] ),
    .B(\u_adc_decim/net190 ),
    .Y(\u_adc_decim/_0948_ ));
 sky130_fd_sc_hd__o21ai_0 \u_adc_decim/_1441_  (.A1(\u_adc_decim/net190 ),
    .A2(\u_adc_decim/_0947_ ),
    .B1(\u_adc_decim/_0948_ ),
    .Y(\u_adc_decim/_0161_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1442_  (.A(\u_adc_decim/comb1_r[8] ),
    .B(\u_adc_decim/net190 ),
    .Y(\u_adc_decim/_0949_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1443_  (.A(\u_adc_decim/_0601_ ),
    .B(\u_adc_decim/net181 ),
    .Y(\u_adc_decim/_0950_ ));
 sky130_fd_sc_hd__o21ai_0 \u_adc_decim/_1444_  (.A1(\u_adc_decim/net190 ),
    .A2(\u_adc_decim/_0950_ ),
    .B1(\u_adc_decim/_0949_ ),
    .Y(\u_adc_decim/_0160_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1445_  (.A(\u_adc_decim/comb1_r[9] ),
    .B(\u_adc_decim/_0000_ ),
    .Y(\u_adc_decim/_0951_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1446_  (.A(\u_adc_decim/net215 ),
    .B(\u_adc_decim/diff1_d[9] ),
    .X(\u_adc_decim/_0952_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1447_  (.A(\u_adc_decim/net177 ),
    .B(\u_adc_decim/_0952_ ),
    .Y(\u_adc_decim/_0953_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1448_  (.A1(\u_adc_decim/_0000_ ),
    .A2(\u_adc_decim/_0953_ ),
    .B1(\u_adc_decim/_0951_ ),
    .Y(\u_adc_decim/_0159_ ));
 sky130_fd_sc_hd__clkinv_1 \u_adc_decim/_1449_  (.A(\u_adc_decim/diff2_d[5] ),
    .Y(\u_adc_decim/_0535_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1450_  (.A(\u_adc_decim/comb1_r[10] ),
    .B(\u_adc_decim/net190 ),
    .Y(\u_adc_decim/_0954_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1451_  (.A(\u_adc_decim/_0600_ ),
    .B(\u_adc_decim/net173 ),
    .Y(\u_adc_decim/_0955_ ));
 sky130_fd_sc_hd__o21ai_0 \u_adc_decim/_1452_  (.A1(\u_adc_decim/net190 ),
    .A2(\u_adc_decim/_0955_ ),
    .B1(\u_adc_decim/_0954_ ),
    .Y(\u_adc_decim/_0158_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1453_  (.A(\u_adc_decim/comb1_r[11] ),
    .B(\u_adc_decim/_0000_ ),
    .Y(\u_adc_decim/_0956_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1454_  (.A(\u_adc_decim/diff1_d[11] ),
    .B(\u_adc_decim/int3[11] ),
    .X(\u_adc_decim/_0957_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1455_  (.A(\u_adc_decim/net170 ),
    .B(\u_adc_decim/_0957_ ),
    .Y(\u_adc_decim/_0958_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1456_  (.A1(\u_adc_decim/_0000_ ),
    .A2(\u_adc_decim/_0958_ ),
    .B1(\u_adc_decim/_0956_ ),
    .Y(\u_adc_decim/_0157_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1457_  (.A(\u_adc_decim/comb1_r[12] ),
    .B(\u_adc_decim/net190 ),
    .Y(\u_adc_decim/_0225_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1458_  (.A(\u_adc_decim/_0599_ ),
    .B(\u_adc_decim/net167 ),
    .Y(\u_adc_decim/_0226_ ));
 sky130_fd_sc_hd__o21ai_0 \u_adc_decim/_1459_  (.A1(\u_adc_decim/net190 ),
    .A2(\u_adc_decim/_0226_ ),
    .B1(\u_adc_decim/_0225_ ),
    .Y(\u_adc_decim/_0156_ ));
 sky130_fd_sc_hd__clkinv_1 \u_adc_decim/_1460_  (.A(\u_adc_decim/diff2_d[6] ),
    .Y(\u_adc_decim/_0536_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1461_  (.A(\u_adc_decim/comb1_r[13] ),
    .B(\u_adc_decim/_0000_ ),
    .Y(\u_adc_decim/_0227_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1462_  (.A(\u_adc_decim/diff1_d[13] ),
    .B(\u_adc_decim/int3[13] ),
    .X(\u_adc_decim/_0228_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1463_  (.A(\u_adc_decim/net164 ),
    .B(\u_adc_decim/_0228_ ),
    .Y(\u_adc_decim/_0229_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1464_  (.A1(\u_adc_decim/_0000_ ),
    .A2(\u_adc_decim/_0229_ ),
    .B1(\u_adc_decim/_0227_ ),
    .Y(\u_adc_decim/_0155_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1465_  (.A(\u_adc_decim/comb1_r[14] ),
    .B(\u_adc_decim/net190 ),
    .Y(\u_adc_decim/_0230_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1466_  (.A(\u_adc_decim/_0598_ ),
    .B(\u_adc_decim/net160 ),
    .Y(\u_adc_decim/_0231_ ));
 sky130_fd_sc_hd__o21ai_0 \u_adc_decim/_1467_  (.A1(\u_adc_decim/net190 ),
    .A2(\u_adc_decim/_0231_ ),
    .B1(\u_adc_decim/_0230_ ),
    .Y(\u_adc_decim/_0154_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1468_  (.A(\u_adc_decim/comb1_r[15] ),
    .B(\u_adc_decim/_0000_ ),
    .Y(\u_adc_decim/_0232_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1469_  (.A(\u_adc_decim/diff1_d[15] ),
    .B(\u_adc_decim/int3[15] ),
    .X(\u_adc_decim/_0233_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1470_  (.A(\u_adc_decim/net157 ),
    .B(\u_adc_decim/_0233_ ),
    .Y(\u_adc_decim/_0234_ ));
 sky130_fd_sc_hd__clkinv_1 \u_adc_decim/_1471_  (.A(\u_adc_decim/diff2_d[10] ),
    .Y(\u_adc_decim/_0537_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1472_  (.A1(\u_adc_decim/_0000_ ),
    .A2(\u_adc_decim/_0234_ ),
    .B1(\u_adc_decim/_0232_ ),
    .Y(\u_adc_decim/_0153_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1473_  (.A(\u_adc_decim/_0597_ ),
    .B(\u_adc_decim/_0631_ ),
    .Y(\u_adc_decim/_0235_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1474_  (.A(\u_adc_decim/net191 ),
    .B(\u_adc_decim/_0632_ ),
    .Y(\u_adc_decim/_0236_ ));
 sky130_fd_sc_hd__a22o_1 \u_adc_decim/_1475_  (.A1(\u_adc_decim/comb1_r[16] ),
    .A2(\u_adc_decim/net191 ),
    .B1(\u_adc_decim/_0235_ ),
    .B2(\u_adc_decim/_0236_ ),
    .X(\u_adc_decim/_0152_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1476_  (.A(\u_adc_decim/comb1_r[17] ),
    .B(\u_adc_decim/_0000_ ),
    .Y(\u_adc_decim/_0237_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1477_  (.A(\u_adc_decim/diff1_d[17] ),
    .B(\u_adc_decim/int3[17] ),
    .X(\u_adc_decim/_0238_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1478_  (.A(\u_adc_decim/net149 ),
    .B(\u_adc_decim/_0238_ ),
    .Y(\u_adc_decim/_0239_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1479_  (.A1(\u_adc_decim/_0000_ ),
    .A2(\u_adc_decim/_0239_ ),
    .B1(\u_adc_decim/_0237_ ),
    .Y(\u_adc_decim/_0151_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1480_  (.A(\u_adc_decim/comb1_r[18] ),
    .B(\u_adc_decim/net190 ),
    .Y(\u_adc_decim/_0240_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1481_  (.A(\u_adc_decim/_0596_ ),
    .B(\u_adc_decim/net146 ),
    .Y(\u_adc_decim/_0241_ ));
 sky130_fd_sc_hd__clkinv_1 \u_adc_decim/_1482_  (.A(\u_adc_decim/diff2_d[22] ),
    .Y(\u_adc_decim/_0538_ ));
 sky130_fd_sc_hd__o21ai_0 \u_adc_decim/_1483_  (.A1(\u_adc_decim/net190 ),
    .A2(\u_adc_decim/_0241_ ),
    .B1(\u_adc_decim/_0240_ ),
    .Y(\u_adc_decim/_0150_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1484_  (.A(\u_adc_decim/comb1_r[19] ),
    .B(\u_adc_decim/_0000_ ),
    .Y(\u_adc_decim/_0242_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1485_  (.A(\u_adc_decim/diff1_d[19] ),
    .B(\u_adc_decim/int3[19] ),
    .X(\u_adc_decim/_0243_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1486_  (.A(\u_adc_decim/net143 ),
    .B(\u_adc_decim/_0243_ ),
    .Y(\u_adc_decim/_0244_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1487_  (.A1(\u_adc_decim/_0000_ ),
    .A2(\u_adc_decim/_0244_ ),
    .B1(\u_adc_decim/_0242_ ),
    .Y(\u_adc_decim/_0149_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1488_  (.A(\u_adc_decim/comb1_r[20] ),
    .B(\u_adc_decim/net190 ),
    .Y(\u_adc_decim/_0245_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1489_  (.A(\u_adc_decim/_0595_ ),
    .B(\u_adc_decim/net141 ),
    .Y(\u_adc_decim/_0246_ ));
 sky130_fd_sc_hd__o21ai_0 \u_adc_decim/_1490_  (.A1(\u_adc_decim/net190 ),
    .A2(\u_adc_decim/_0246_ ),
    .B1(\u_adc_decim/_0245_ ),
    .Y(\u_adc_decim/_0148_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1491_  (.A(\u_adc_decim/comb1_r[21] ),
    .B(\u_adc_decim/_0000_ ),
    .Y(\u_adc_decim/_0247_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1492_  (.A(\u_adc_decim/diff1_d[21] ),
    .B(\u_adc_decim/int3[21] ),
    .X(\u_adc_decim/_0248_ ));
 sky130_fd_sc_hd__clkinv_1 \u_adc_decim/_1493_  (.A(\u_adc_decim/diff2_d[23] ),
    .Y(\u_adc_decim/_0539_ ));
 sky130_fd_sc_hd__xnor2_2 \u_adc_decim/_1494_  (.A(\u_adc_decim/net139 ),
    .B(\u_adc_decim/_0248_ ),
    .Y(\u_adc_decim/_0249_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1495_  (.A1(\u_adc_decim/_0000_ ),
    .A2(\u_adc_decim/_0249_ ),
    .B1(\u_adc_decim/_0247_ ),
    .Y(\u_adc_decim/_0147_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1496_  (.A(\u_adc_decim/comb1_r[22] ),
    .B(\u_adc_decim/net191 ),
    .Y(\u_adc_decim/_0250_ ));
 sky130_fd_sc_hd__xnor2_4 \u_adc_decim/_1497_  (.A(\u_adc_decim/_0594_ ),
    .B(\u_adc_decim/net137 ),
    .Y(\u_adc_decim/_0251_ ));
 sky130_fd_sc_hd__o21ai_2 \u_adc_decim/_1498_  (.A1(\u_adc_decim/net191 ),
    .A2(\u_adc_decim/_0251_ ),
    .B1(\u_adc_decim/_0250_ ),
    .Y(\u_adc_decim/_0146_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1499_  (.A(\u_adc_decim/comb1_r[23] ),
    .B(\u_adc_decim/_0000_ ),
    .Y(\u_adc_decim/_0252_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1500_  (.A(\u_adc_decim/diff1_d[23] ),
    .B(\u_adc_decim/int3[23] ),
    .X(\u_adc_decim/_0253_ ));
 sky130_fd_sc_hd__xnor2_2 \u_adc_decim/_1501_  (.A(\u_adc_decim/net134 ),
    .B(\u_adc_decim/_0253_ ),
    .Y(\u_adc_decim/_0254_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1502_  (.A1(\u_adc_decim/_0000_ ),
    .A2(\u_adc_decim/_0254_ ),
    .B1(\u_adc_decim/_0252_ ),
    .Y(\u_adc_decim/_0145_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1503_  (.A(\u_adc_decim/net13 ),
    .B(\u_adc_decim/net236 ),
    .Y(\u_adc_decim/_0255_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1504_  (.A(adc_data[15]),
    .B(\u_adc_decim/net243 ),
    .Y(\u_adc_decim/_0540_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1505_  (.A(\u_adc_decim/net236 ),
    .B(\u_adc_decim/_0646_ ),
    .Y(\u_adc_decim/_0144_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1506_  (.A(\u_adc_decim/net198 ),
    .B(\u_adc_decim/net197 ),
    .Y(\u_adc_decim/_0256_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1507_  (.A(\u_adc_decim/net13 ),
    .B(\u_adc_decim/net235 ),
    .Y(\u_adc_decim/_0257_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1508_  (.A1(\u_adc_decim/net13 ),
    .A2(\u_adc_decim/_0256_ ),
    .B1(\u_adc_decim/_0257_ ),
    .Y(\u_adc_decim/_0143_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1509_  (.A(\u_adc_decim/_0830_ ),
    .B(\u_adc_decim/_0831_ ),
    .Y(\u_adc_decim/_0258_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1510_  (.A(\u_adc_decim/net13 ),
    .B(\u_adc_decim/net234 ),
    .Y(\u_adc_decim/_0259_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1511_  (.A1(\u_adc_decim/net13 ),
    .A2(\u_adc_decim/_0258_ ),
    .B1(\u_adc_decim/_0259_ ),
    .Y(\u_adc_decim/_0142_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1512_  (.A(\u_adc_decim/net13 ),
    .B(\u_adc_decim/int2[3] ),
    .Y(\u_adc_decim/_0260_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1513_  (.A(\u_adc_decim/int2[3] ),
    .B(\u_adc_decim/int1[3] ),
    .X(\u_adc_decim/_0261_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1514_  (.A(\u_adc_decim/net194 ),
    .B(\u_adc_decim/_0261_ ),
    .Y(\u_adc_decim/_0262_ ));
 sky130_fd_sc_hd__clkinv_1 \u_adc_decim/_1515_  (.A(\u_adc_decim/comb2_r[6] ),
    .Y(\u_adc_decim/_0487_ ));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 \u_adc_decim/_1516_  (.A(\u_adc_decim/diff3_d[23] ),
    .SLEEP(\u_adc_decim/comb2_r[23] ),
    .X(\u_adc_decim/_0541_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1517_  (.A1(\u_adc_decim/net13 ),
    .A2(\u_adc_decim/_0262_ ),
    .B1(\u_adc_decim/_0260_ ),
    .Y(\u_adc_decim/_0141_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1518_  (.A(\u_adc_decim/_0826_ ),
    .B(\u_adc_decim/net274 ),
    .Y(\u_adc_decim/_0263_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1519_  (.A(\u_adc_decim/net13 ),
    .B(\u_adc_decim/int2[4] ),
    .Y(\u_adc_decim/_0264_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1520_  (.A1(\u_adc_decim/net13 ),
    .A2(\u_adc_decim/_0263_ ),
    .B1(\u_adc_decim/_0264_ ),
    .Y(\u_adc_decim/_0140_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1521_  (.A(\u_adc_decim/net275 ),
    .B(\u_adc_decim/_0835_ ),
    .Y(\u_adc_decim/_0265_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1522_  (.A(\u_adc_decim/net13 ),
    .B(\u_adc_decim/int2[5] ),
    .Y(\u_adc_decim/_0266_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1523_  (.A1(\u_adc_decim/net13 ),
    .A2(\u_adc_decim/_0265_ ),
    .B1(\u_adc_decim/_0266_ ),
    .Y(\u_adc_decim/_0139_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1524_  (.A(\u_adc_decim/net188 ),
    .B(\u_adc_decim/_0837_ ),
    .Y(\u_adc_decim/_0267_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1525_  (.A(\u_adc_decim/net13 ),
    .B(\u_adc_decim/int2[6] ),
    .Y(\u_adc_decim/_0268_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1526_  (.A1(\u_adc_decim/net14 ),
    .A2(\u_adc_decim/_0267_ ),
    .B1(\u_adc_decim/_0268_ ),
    .Y(\u_adc_decim/_0138_ ));
 sky130_fd_sc_hd__nand2b_1 \u_adc_decim/_1527_  (.A_N(\u_adc_decim/diff3_d[23] ),
    .B(\u_adc_decim/comb2_r[23] ),
    .Y(\u_adc_decim/_0542_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1528_  (.A(\u_adc_decim/net273 ),
    .B(\u_adc_decim/_0839_ ),
    .Y(\u_adc_decim/_0269_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1529_  (.A(\u_adc_decim/net14 ),
    .B(\u_adc_decim/int2[7] ),
    .Y(\u_adc_decim/_0270_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1530_  (.A1(\u_adc_decim/net14 ),
    .A2(\u_adc_decim/_0269_ ),
    .B1(\u_adc_decim/_0270_ ),
    .Y(\u_adc_decim/_0137_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1531_  (.A(\u_adc_decim/net187 ),
    .B(\u_adc_decim/_0841_ ),
    .Y(\u_adc_decim/_0271_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1532_  (.A(\u_adc_decim/net14 ),
    .B(\u_adc_decim/int2[8] ),
    .Y(\u_adc_decim/_0272_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1533_  (.A1(\u_adc_decim/net14 ),
    .A2(\u_adc_decim/_0271_ ),
    .B1(\u_adc_decim/_0272_ ),
    .Y(\u_adc_decim/_0136_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1534_  (.A(\u_adc_decim/net185 ),
    .B(\u_adc_decim/_0843_ ),
    .Y(\u_adc_decim/_0273_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1535_  (.A(\u_adc_decim/net14 ),
    .B(\u_adc_decim/int2[9] ),
    .Y(\u_adc_decim/_0274_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1536_  (.A1(\u_adc_decim/net14 ),
    .A2(\u_adc_decim/_0273_ ),
    .B1(\u_adc_decim/_0274_ ),
    .Y(\u_adc_decim/_0135_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1537_  (.A(\u_adc_decim/_0825_ ),
    .B(\u_adc_decim/net183 ),
    .Y(\u_adc_decim/_0275_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1538_  (.A(\u_adc_decim/diff3_d[22] ),
    .B(\u_adc_decim/comb2_r[22] ),
    .X(\u_adc_decim/_0543_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1539_  (.A(\u_adc_decim/net14 ),
    .B(\u_adc_decim/int2[10] ),
    .Y(\u_adc_decim/_0276_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1540_  (.A1(\u_adc_decim/net14 ),
    .A2(\u_adc_decim/_0275_ ),
    .B1(\u_adc_decim/_0276_ ),
    .Y(\u_adc_decim/_0134_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1541_  (.A(\u_adc_decim/net13 ),
    .B(\u_adc_decim/int2[11] ),
    .Y(\u_adc_decim/_0277_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1542_  (.A(\u_adc_decim/int2[11] ),
    .B(\u_adc_decim/int1[11] ),
    .X(\u_adc_decim/_0278_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1543_  (.A(\u_adc_decim/net179 ),
    .B(\u_adc_decim/_0278_ ),
    .Y(\u_adc_decim/_0279_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1544_  (.A1(\u_adc_decim/net13 ),
    .A2(\u_adc_decim/_0279_ ),
    .B1(\u_adc_decim/_0277_ ),
    .Y(\u_adc_decim/_0133_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1545_  (.A(\u_adc_decim/_0824_ ),
    .B(\u_adc_decim/net175 ),
    .Y(\u_adc_decim/_0280_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1546_  (.A(\u_adc_decim/net13 ),
    .B(\u_adc_decim/int2[12] ),
    .Y(\u_adc_decim/_0281_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1547_  (.A1(\u_adc_decim/net13 ),
    .A2(\u_adc_decim/_0280_ ),
    .B1(\u_adc_decim/_0281_ ),
    .Y(\u_adc_decim/_0132_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1548_  (.A(\u_adc_decim/_0847_ ),
    .B(\u_adc_decim/_0848_ ),
    .Y(\u_adc_decim/_0282_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1549_  (.A(\u_adc_decim/diff3_d[20] ),
    .B(\u_adc_decim/comb2_r[20] ),
    .X(\u_adc_decim/_0544_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1550_  (.A(\u_adc_decim/net13 ),
    .B(\u_adc_decim/int2[13] ),
    .Y(\u_adc_decim/_0283_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1551_  (.A1(\u_adc_decim/net13 ),
    .A2(\u_adc_decim/_0282_ ),
    .B1(\u_adc_decim/_0283_ ),
    .Y(\u_adc_decim/_0131_ ));
 sky130_fd_sc_hd__and2_0 \u_adc_decim/_1552_  (.A(\u_adc_decim/_0806_ ),
    .B(\u_adc_decim/_0807_ ),
    .X(\u_adc_decim/_0284_ ));
 sky130_fd_sc_hd__o21ai_0 \u_adc_decim/_1553_  (.A1(\u_adc_decim/_0808_ ),
    .A2(\u_adc_decim/_0284_ ),
    .B1(\u_adc_decim/_0849_ ),
    .Y(\u_adc_decim/_0285_ ));
 sky130_fd_sc_hd__nand3_1 \u_adc_decim/_1554_  (.A(\u_adc_decim/net13 ),
    .B(\u_adc_decim/_0850_ ),
    .C(\u_adc_decim/_0285_ ),
    .Y(\u_adc_decim/_0286_ ));
 sky130_fd_sc_hd__o21ai_0 \u_adc_decim/_1555_  (.A1(\u_adc_decim/net13 ),
    .A2(\u_adc_decim/_0511_ ),
    .B1(\u_adc_decim/_0286_ ),
    .Y(\u_adc_decim/_0130_ ));
 sky130_fd_sc_hd__o21ai_0 \u_adc_decim/_1556_  (.A1(\u_adc_decim/_0823_ ),
    .A2(\u_adc_decim/_0850_ ),
    .B1(\u_adc_decim/net13 ),
    .Y(\u_adc_decim/_0287_ ));
 sky130_fd_sc_hd__a21o_1 \u_adc_decim/_1557_  (.A1(\u_adc_decim/_0823_ ),
    .A2(\u_adc_decim/_0850_ ),
    .B1(\u_adc_decim/_0287_ ),
    .X(\u_adc_decim/_0288_ ));
 sky130_fd_sc_hd__o21ai_0 \u_adc_decim/_1558_  (.A1(\u_adc_decim/net13 ),
    .A2(\u_adc_decim/_0512_ ),
    .B1(\u_adc_decim/_0288_ ),
    .Y(\u_adc_decim/_0129_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1559_  (.A(\u_adc_decim/net13 ),
    .B(\u_adc_decim/int2[16] ),
    .Y(\u_adc_decim/_0289_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1560_  (.A(\u_adc_decim/diff3_d[18] ),
    .B(\u_adc_decim/comb2_r[18] ),
    .X(\u_adc_decim/_0545_ ));
 sky130_fd_sc_hd__o21ai_0 \u_adc_decim/_1561_  (.A1(\u_adc_decim/_0823_ ),
    .A2(\u_adc_decim/_0850_ ),
    .B1(\u_adc_decim/_0852_ ),
    .Y(\u_adc_decim/_0290_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1562_  (.A(\u_adc_decim/_0853_ ),
    .B(\u_adc_decim/_0290_ ),
    .Y(\u_adc_decim/_0291_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1563_  (.A1(\u_adc_decim/net13 ),
    .A2(\u_adc_decim/_0291_ ),
    .B1(\u_adc_decim/_0289_ ),
    .Y(\u_adc_decim/_0128_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1564_  (.A(\u_adc_decim/_0822_ ),
    .B(\u_adc_decim/_0853_ ),
    .Y(\u_adc_decim/_0292_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1565_  (.A(\u_adc_decim/net13 ),
    .B(\u_adc_decim/int2[17] ),
    .Y(\u_adc_decim/_0293_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1566_  (.A1(\u_adc_decim/net13 ),
    .A2(\u_adc_decim/_0292_ ),
    .B1(\u_adc_decim/_0293_ ),
    .Y(\u_adc_decim/_0127_ ));
 sky130_fd_sc_hd__o21ai_0 \u_adc_decim/_1567_  (.A1(\u_adc_decim/_0822_ ),
    .A2(\u_adc_decim/_0853_ ),
    .B1(\u_adc_decim/_0855_ ),
    .Y(\u_adc_decim/_0294_ ));
 sky130_fd_sc_hd__nand2b_1 \u_adc_decim/_1568_  (.A_N(\u_adc_decim/net158 ),
    .B(\u_adc_decim/_0294_ ),
    .Y(\u_adc_decim/_0295_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1569_  (.A(\u_adc_decim/net13 ),
    .B(\u_adc_decim/int2[18] ),
    .Y(\u_adc_decim/_0296_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1570_  (.A1(\u_adc_decim/net13 ),
    .A2(\u_adc_decim/_0295_ ),
    .B1(\u_adc_decim/_0296_ ),
    .Y(\u_adc_decim/_0126_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1571_  (.A(\u_adc_decim/diff3_d[16] ),
    .B(\u_adc_decim/comb2_r[16] ),
    .X(\u_adc_decim/_0546_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1572_  (.A(\u_adc_decim/_0821_ ),
    .B(\u_adc_decim/net158 ),
    .Y(\u_adc_decim/_0297_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1573_  (.A(\u_adc_decim/net13 ),
    .B(\u_adc_decim/int2[19] ),
    .Y(\u_adc_decim/_0298_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1574_  (.A1(\u_adc_decim/net13 ),
    .A2(\u_adc_decim/_0297_ ),
    .B1(\u_adc_decim/_0298_ ),
    .Y(\u_adc_decim/_0125_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1575_  (.A(\u_adc_decim/net154 ),
    .B(\u_adc_decim/_0859_ ),
    .Y(\u_adc_decim/_0299_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1576_  (.A(\u_adc_decim/net13 ),
    .B(\u_adc_decim/int2[20] ),
    .Y(\u_adc_decim/_0300_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1577_  (.A1(\u_adc_decim/net13 ),
    .A2(\u_adc_decim/_0299_ ),
    .B1(\u_adc_decim/_0300_ ),
    .Y(\u_adc_decim/_0124_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1578_  (.A1(\u_adc_decim/net154 ),
    .A2(\u_adc_decim/_0859_ ),
    .B1(\u_adc_decim/_0820_ ),
    .Y(\u_adc_decim/_0301_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1579_  (.A(adc_en),
    .B(\u_adc_decim/_0860_ ),
    .Y(\u_adc_decim/_0302_ ));
 sky130_fd_sc_hd__o22ai_1 \u_adc_decim/_1580_  (.A1(adc_en),
    .A2(\u_adc_decim/_0513_ ),
    .B1(\u_adc_decim/_0301_ ),
    .B2(\u_adc_decim/_0302_ ),
    .Y(\u_adc_decim/_0123_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1581_  (.A(\u_adc_decim/_0860_ ),
    .B(\u_adc_decim/_0862_ ),
    .Y(\u_adc_decim/_0303_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1582_  (.A(\u_adc_decim/diff3_d[14] ),
    .B(\u_adc_decim/comb2_r[14] ),
    .X(\u_adc_decim/_0547_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1583_  (.A(\u_adc_decim/_0863_ ),
    .B(\u_adc_decim/_0303_ ),
    .Y(\u_adc_decim/_0304_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1584_  (.A(adc_en),
    .B(\u_adc_decim/int2[22] ),
    .Y(\u_adc_decim/_0305_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1585_  (.A1(adc_en),
    .A2(\u_adc_decim/_0304_ ),
    .B1(\u_adc_decim/_0305_ ),
    .Y(\u_adc_decim/_0122_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1586_  (.A(\u_adc_decim/_0819_ ),
    .B(\u_adc_decim/_0863_ ),
    .Y(\u_adc_decim/_0306_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1587_  (.A(adc_en),
    .B(\u_adc_decim/int2[23] ),
    .Y(\u_adc_decim/_0307_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1588_  (.A1(adc_en),
    .A2(\u_adc_decim/_0306_ ),
    .B1(\u_adc_decim/_0307_ ),
    .Y(\u_adc_decim/_0121_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1589_  (.A(\u_adc_decim/net225 ),
    .B(\u_adc_decim/_0000_ ),
    .Y(\u_adc_decim/_0308_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1590_  (.A(\u_adc_decim/net233 ),
    .B(\u_adc_decim/net191 ),
    .Y(\u_adc_decim/_0309_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1591_  (.A(\u_adc_decim/_0308_ ),
    .B(\u_adc_decim/_0309_ ),
    .Y(\u_adc_decim/_0120_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1592_  (.A(\u_adc_decim/net224 ),
    .B(\u_adc_decim/_0000_ ),
    .Y(\u_adc_decim/_0310_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1593_  (.A(\u_adc_decim/diff3_d[12] ),
    .B(\u_adc_decim/comb2_r[12] ),
    .X(\u_adc_decim/_0548_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1594_  (.A(\u_adc_decim/net232 ),
    .B(\u_adc_decim/net190 ),
    .Y(\u_adc_decim/_0311_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1595_  (.A(\u_adc_decim/_0310_ ),
    .B(\u_adc_decim/_0311_ ),
    .Y(\u_adc_decim/_0119_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1596_  (.A(\u_adc_decim/diff1_d[2] ),
    .B(\u_adc_decim/net190 ),
    .Y(\u_adc_decim/_0312_ ));
 sky130_fd_sc_hd__o21ai_0 \u_adc_decim/_1597_  (.A1(\u_adc_decim/_0514_ ),
    .A2(\u_adc_decim/net190 ),
    .B1(\u_adc_decim/_0312_ ),
    .Y(\u_adc_decim/_0118_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1598_  (.A(\u_adc_decim/net221 ),
    .B(\u_adc_decim/_0000_ ),
    .Y(\u_adc_decim/_0313_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1599_  (.A(\u_adc_decim/diff1_d[3] ),
    .B(\u_adc_decim/net190 ),
    .Y(\u_adc_decim/_0314_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1600_  (.A(\u_adc_decim/_0313_ ),
    .B(\u_adc_decim/_0314_ ),
    .Y(\u_adc_decim/_0117_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1601_  (.A(\u_adc_decim/diff1_d[4] ),
    .B(\u_adc_decim/net190 ),
    .Y(\u_adc_decim/_0315_ ));
 sky130_fd_sc_hd__o21ai_0 \u_adc_decim/_1602_  (.A1(\u_adc_decim/_0515_ ),
    .A2(\u_adc_decim/net190 ),
    .B1(\u_adc_decim/_0315_ ),
    .Y(\u_adc_decim/_0116_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1603_  (.A(\u_adc_decim/net219 ),
    .B(\u_adc_decim/_0000_ ),
    .Y(\u_adc_decim/_0316_ ));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 \u_adc_decim/_1604_  (.A(\u_adc_decim/comb2_r[10] ),
    .SLEEP(\u_adc_decim/diff3_d[10] ),
    .X(\u_adc_decim/_0549_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1605_  (.A(\u_adc_decim/diff1_d[5] ),
    .B(\u_adc_decim/net190 ),
    .Y(\u_adc_decim/_0317_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1606_  (.A(\u_adc_decim/_0316_ ),
    .B(\u_adc_decim/_0317_ ),
    .Y(\u_adc_decim/_0115_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1607_  (.A(\u_adc_decim/diff1_d[6] ),
    .B(\u_adc_decim/net190 ),
    .Y(\u_adc_decim/_0318_ ));
 sky130_fd_sc_hd__o21ai_0 \u_adc_decim/_1608_  (.A1(\u_adc_decim/_0516_ ),
    .A2(\u_adc_decim/net190 ),
    .B1(\u_adc_decim/_0318_ ),
    .Y(\u_adc_decim/_0114_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1609_  (.A(\u_adc_decim/net217 ),
    .B(\u_adc_decim/_0000_ ),
    .Y(\u_adc_decim/_0319_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1610_  (.A(\u_adc_decim/diff1_d[7] ),
    .B(\u_adc_decim/net190 ),
    .Y(\u_adc_decim/_0320_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1611_  (.A(\u_adc_decim/_0319_ ),
    .B(\u_adc_decim/_0320_ ),
    .Y(\u_adc_decim/_0113_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1612_  (.A(\u_adc_decim/diff1_d[8] ),
    .B(\u_adc_decim/net190 ),
    .Y(\u_adc_decim/_0321_ ));
 sky130_fd_sc_hd__o21ai_0 \u_adc_decim/_1613_  (.A1(\u_adc_decim/_0517_ ),
    .A2(\u_adc_decim/net190 ),
    .B1(\u_adc_decim/_0321_ ),
    .Y(\u_adc_decim/_0112_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1614_  (.A(\u_adc_decim/diff1_d[9] ),
    .B(\u_adc_decim/net190 ),
    .Y(\u_adc_decim/_0322_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1615_  (.A(\u_adc_decim/diff3_d[10] ),
    .B(\u_adc_decim/comb2_r[10] ),
    .Y(\u_adc_decim/_0550_ ));
 sky130_fd_sc_hd__o21ai_0 \u_adc_decim/_1616_  (.A1(\u_adc_decim/net206 ),
    .A2(\u_adc_decim/net190 ),
    .B1(\u_adc_decim/_0322_ ),
    .Y(\u_adc_decim/_0111_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1617_  (.A(\u_adc_decim/diff1_d[10] ),
    .B(\u_adc_decim/net191 ),
    .Y(\u_adc_decim/_0323_ ));
 sky130_fd_sc_hd__o21ai_0 \u_adc_decim/_1618_  (.A1(\u_adc_decim/_0518_ ),
    .A2(\u_adc_decim/net191 ),
    .B1(\u_adc_decim/_0323_ ),
    .Y(\u_adc_decim/_0110_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1619_  (.A(\u_adc_decim/diff1_d[11] ),
    .B(\u_adc_decim/net191 ),
    .Y(\u_adc_decim/_0324_ ));
 sky130_fd_sc_hd__o21ai_0 \u_adc_decim/_1620_  (.A1(\u_adc_decim/_0519_ ),
    .A2(\u_adc_decim/net191 ),
    .B1(\u_adc_decim/_0324_ ),
    .Y(\u_adc_decim/_0109_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1621_  (.A(\u_adc_decim/diff1_d[12] ),
    .B(\u_adc_decim/net191 ),
    .Y(\u_adc_decim/_0325_ ));
 sky130_fd_sc_hd__o21ai_0 \u_adc_decim/_1622_  (.A1(\u_adc_decim/_0520_ ),
    .A2(\u_adc_decim/net191 ),
    .B1(\u_adc_decim/_0325_ ),
    .Y(\u_adc_decim/_0108_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1623_  (.A(\u_adc_decim/diff1_d[13] ),
    .B(\u_adc_decim/net191 ),
    .Y(\u_adc_decim/_0326_ ));
 sky130_fd_sc_hd__o21ai_0 \u_adc_decim/_1624_  (.A1(\u_adc_decim/_0521_ ),
    .A2(\u_adc_decim/net191 ),
    .B1(\u_adc_decim/_0326_ ),
    .Y(\u_adc_decim/_0107_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1625_  (.A(\u_adc_decim/diff1_d[14] ),
    .B(\u_adc_decim/net191 ),
    .Y(\u_adc_decim/_0327_ ));
 sky130_fd_sc_hd__clkinv_1 \u_adc_decim/_1626_  (.A(\u_adc_decim/diff3_d[7] ),
    .Y(\u_adc_decim/_0488_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1627_  (.A(\u_adc_decim/diff3_d[8] ),
    .B(\u_adc_decim/net226 ),
    .Y(\u_adc_decim/_0551_ ));
 sky130_fd_sc_hd__o21ai_0 \u_adc_decim/_1628_  (.A1(\u_adc_decim/_0522_ ),
    .A2(\u_adc_decim/net191 ),
    .B1(\u_adc_decim/_0327_ ),
    .Y(\u_adc_decim/_0106_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1629_  (.A(\u_adc_decim/diff1_d[15] ),
    .B(\u_adc_decim/net191 ),
    .Y(\u_adc_decim/_0328_ ));
 sky130_fd_sc_hd__o21ai_0 \u_adc_decim/_1630_  (.A1(\u_adc_decim/_0523_ ),
    .A2(\u_adc_decim/net191 ),
    .B1(\u_adc_decim/_0328_ ),
    .Y(\u_adc_decim/_0105_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1631_  (.A(\u_adc_decim/int3[16] ),
    .B(\u_adc_decim/_0000_ ),
    .Y(\u_adc_decim/_0329_ ));
 sky130_fd_sc_hd__o21ai_0 \u_adc_decim/_1632_  (.A1(\u_adc_decim/_0524_ ),
    .A2(\u_adc_decim/_0000_ ),
    .B1(\u_adc_decim/_0329_ ),
    .Y(\u_adc_decim/_0104_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1633_  (.A(\u_adc_decim/diff1_d[17] ),
    .B(\u_adc_decim/net191 ),
    .Y(\u_adc_decim/_0330_ ));
 sky130_fd_sc_hd__o21ai_0 \u_adc_decim/_1634_  (.A1(\u_adc_decim/_0525_ ),
    .A2(\u_adc_decim/net191 ),
    .B1(\u_adc_decim/_0330_ ),
    .Y(\u_adc_decim/_0103_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1635_  (.A(\u_adc_decim/diff1_d[18] ),
    .B(\u_adc_decim/net191 ),
    .Y(\u_adc_decim/_0331_ ));
 sky130_fd_sc_hd__o21ai_0 \u_adc_decim/_1636_  (.A1(\u_adc_decim/_0526_ ),
    .A2(\u_adc_decim/net191 ),
    .B1(\u_adc_decim/_0331_ ),
    .Y(\u_adc_decim/_0102_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1637_  (.A(\u_adc_decim/diff1_d[19] ),
    .B(\u_adc_decim/net191 ),
    .Y(\u_adc_decim/_0332_ ));
 sky130_fd_sc_hd__nand2b_1 \u_adc_decim/_1638_  (.A_N(\u_adc_decim/comb2_r[0] ),
    .B(\u_adc_decim/diff3_d[0] ),
    .Y(\u_adc_decim/_0552_ ));
 sky130_fd_sc_hd__o21ai_0 \u_adc_decim/_1639_  (.A1(\u_adc_decim/_0527_ ),
    .A2(\u_adc_decim/net191 ),
    .B1(\u_adc_decim/_0332_ ),
    .Y(\u_adc_decim/_0101_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1640_  (.A(\u_adc_decim/diff1_d[20] ),
    .B(\u_adc_decim/net191 ),
    .Y(\u_adc_decim/_0333_ ));
 sky130_fd_sc_hd__o21ai_0 \u_adc_decim/_1641_  (.A1(\u_adc_decim/_0528_ ),
    .A2(\u_adc_decim/net191 ),
    .B1(\u_adc_decim/_0333_ ),
    .Y(\u_adc_decim/_0100_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1642_  (.A(\u_adc_decim/diff1_d[21] ),
    .B(\u_adc_decim/net191 ),
    .Y(\u_adc_decim/_0334_ ));
 sky130_fd_sc_hd__o21ai_0 \u_adc_decim/_1643_  (.A1(\u_adc_decim/_0529_ ),
    .A2(\u_adc_decim/net191 ),
    .B1(\u_adc_decim/_0334_ ),
    .Y(\u_adc_decim/_0099_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1644_  (.A(\u_adc_decim/diff1_d[22] ),
    .B(\u_adc_decim/net191 ),
    .Y(\u_adc_decim/_0335_ ));
 sky130_fd_sc_hd__o21ai_0 \u_adc_decim/_1645_  (.A1(\u_adc_decim/_0530_ ),
    .A2(\u_adc_decim/net191 ),
    .B1(\u_adc_decim/_0335_ ),
    .Y(\u_adc_decim/_0098_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1646_  (.A(\u_adc_decim/diff1_d[23] ),
    .B(\u_adc_decim/net191 ),
    .Y(\u_adc_decim/_0336_ ));
 sky130_fd_sc_hd__o21ai_0 \u_adc_decim/_1647_  (.A1(\u_adc_decim/_0531_ ),
    .A2(\u_adc_decim/net191 ),
    .B1(\u_adc_decim/_0336_ ),
    .Y(\u_adc_decim/_0097_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1648_  (.A(\u_adc_decim/net240 ),
    .B(\u_adc_decim/net213 ),
    .Y(\u_adc_decim/_0337_ ));
 sky130_fd_sc_hd__maj3_1 \u_adc_decim/_1649_  (.A(\u_adc_decim/_0482_ ),
    .B(\u_adc_decim/_0552_ ),
    .C(\u_adc_decim/comb2_r[1] ),
    .X(\u_adc_decim/_0553_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1650_  (.A(\u_adc_decim/net231 ),
    .B(\u_adc_decim/strobe_d1 ),
    .Y(\u_adc_decim/_0338_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1651_  (.A1(\u_adc_decim/strobe_d1 ),
    .A2(\u_adc_decim/_0337_ ),
    .B1(\u_adc_decim/_0338_ ),
    .Y(\u_adc_decim/_0096_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1652_  (.A(\u_adc_decim/_0762_ ),
    .B(\u_adc_decim/_0763_ ),
    .Y(\u_adc_decim/_0339_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1653_  (.A(\u_adc_decim/_0764_ ),
    .B(\u_adc_decim/_0339_ ),
    .Y(\u_adc_decim/_0340_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1654_  (.A(\u_adc_decim/strobe_d1 ),
    .B(\u_adc_decim/net230 ),
    .Y(\u_adc_decim/_0341_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1655_  (.A1(\u_adc_decim/strobe_d1 ),
    .A2(\u_adc_decim/_0340_ ),
    .B1(\u_adc_decim/_0341_ ),
    .Y(\u_adc_decim/_0095_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1656_  (.A(\u_adc_decim/net195 ),
    .B(\u_adc_decim/_0766_ ),
    .Y(\u_adc_decim/_0342_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1657_  (.A(\u_adc_decim/strobe_d1 ),
    .B(\u_adc_decim/net229 ),
    .Y(\u_adc_decim/_0343_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1658_  (.A1(\u_adc_decim/strobe_d1 ),
    .A2(\u_adc_decim/_0342_ ),
    .B1(\u_adc_decim/_0343_ ),
    .Y(\u_adc_decim/_0094_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1659_  (.A(\u_adc_decim/strobe_d1 ),
    .B(\u_adc_decim/net228 ),
    .Y(\u_adc_decim/_0344_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1660_  (.A1(\u_adc_decim/_0483_ ),
    .A2(\u_adc_decim/comb2_r[2] ),
    .B1(\u_adc_decim/_0553_ ),
    .Y(\u_adc_decim/_0554_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1661_  (.A(\u_adc_decim/_0760_ ),
    .B(\u_adc_decim/net196 ),
    .Y(\u_adc_decim/_0345_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1662_  (.A(\u_adc_decim/net192 ),
    .B(\u_adc_decim/_0345_ ),
    .Y(\u_adc_decim/_0346_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1663_  (.A1(\u_adc_decim/strobe_d1 ),
    .A2(\u_adc_decim/_0346_ ),
    .B1(\u_adc_decim/_0344_ ),
    .Y(\u_adc_decim/_0093_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1664_  (.A(\u_adc_decim/_0759_ ),
    .B(\u_adc_decim/net269 ),
    .Y(\u_adc_decim/_0347_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1665_  (.A(\u_adc_decim/strobe_d1 ),
    .B(\u_adc_decim/comb2_r[4] ),
    .Y(\u_adc_decim/_0348_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1666_  (.A1(\u_adc_decim/strobe_d1 ),
    .A2(\u_adc_decim/_0347_ ),
    .B1(\u_adc_decim/_0348_ ),
    .Y(\u_adc_decim/_0092_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1667_  (.A(\u_adc_decim/_0770_ ),
    .B(\u_adc_decim/_0771_ ),
    .Y(\u_adc_decim/_0349_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1668_  (.A(\u_adc_decim/strobe_d1 ),
    .B(\u_adc_decim/comb2_r[5] ),
    .Y(\u_adc_decim/_0350_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1669_  (.A1(\u_adc_decim/strobe_d1 ),
    .A2(\u_adc_decim/_0349_ ),
    .B1(\u_adc_decim/_0350_ ),
    .Y(\u_adc_decim/_0091_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1670_  (.A(\u_adc_decim/_0758_ ),
    .B(\u_adc_decim/_0772_ ),
    .Y(\u_adc_decim/_0351_ ));
 sky130_fd_sc_hd__o22ai_1 \u_adc_decim/_1671_  (.A1(\u_adc_decim/_0483_ ),
    .A2(\u_adc_decim/comb2_r[2] ),
    .B1(\u_adc_decim/_0484_ ),
    .B2(\u_adc_decim/comb2_r[3] ),
    .Y(\u_adc_decim/_0555_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1672_  (.A(\u_adc_decim/strobe_d1 ),
    .B(\u_adc_decim/comb2_r[6] ),
    .Y(\u_adc_decim/_0352_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1673_  (.A1(\u_adc_decim/strobe_d1 ),
    .A2(\u_adc_decim/_0351_ ),
    .B1(\u_adc_decim/_0352_ ),
    .Y(\u_adc_decim/_0090_ ));
 sky130_fd_sc_hd__nor2b_1 \u_adc_decim/_1674_  (.A(\u_adc_decim/_0756_ ),
    .B_N(\u_adc_decim/_0757_ ),
    .Y(\u_adc_decim/_0353_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1675_  (.A(\u_adc_decim/net265 ),
    .B(\u_adc_decim/_0353_ ),
    .Y(\u_adc_decim/_0354_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1676_  (.A(\u_adc_decim/net244 ),
    .B(\u_adc_decim/net227 ),
    .Y(\u_adc_decim/_0355_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1677_  (.A1(\u_adc_decim/net244 ),
    .A2(\u_adc_decim/_0354_ ),
    .B1(\u_adc_decim/_0355_ ),
    .Y(\u_adc_decim/_0089_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1678_  (.A(\u_adc_decim/_0755_ ),
    .B(\u_adc_decim/net264 ),
    .Y(\u_adc_decim/_0356_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1679_  (.A(\u_adc_decim/net244 ),
    .B(\u_adc_decim/net226 ),
    .Y(\u_adc_decim/_0357_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1680_  (.A1(\u_adc_decim/net244 ),
    .A2(\u_adc_decim/_0356_ ),
    .B1(\u_adc_decim/_0357_ ),
    .Y(\u_adc_decim/_0088_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1681_  (.A(\u_adc_decim/comb1_r[9] ),
    .B(\u_adc_decim/diff2_d[9] ),
    .X(\u_adc_decim/_0358_ ));
 sky130_fd_sc_hd__o22ai_1 \u_adc_decim/_1682_  (.A1(\u_adc_decim/diff3_d[4] ),
    .A2(\u_adc_decim/_0485_ ),
    .B1(\u_adc_decim/_0555_ ),
    .B2(\u_adc_decim/_0554_ ),
    .Y(\u_adc_decim/_0556_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1683_  (.A(\u_adc_decim/net263 ),
    .B(\u_adc_decim/_0358_ ),
    .Y(\u_adc_decim/_0359_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1684_  (.A(\u_adc_decim/net244 ),
    .B(\u_adc_decim/comb2_r[9] ),
    .Y(\u_adc_decim/_0360_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1685_  (.A1(\u_adc_decim/net244 ),
    .A2(\u_adc_decim/_0359_ ),
    .B1(\u_adc_decim/_0360_ ),
    .Y(\u_adc_decim/_0087_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1686_  (.A(\u_adc_decim/_0752_ ),
    .B(\u_adc_decim/net176 ),
    .Y(\u_adc_decim/_0361_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1687_  (.A(\u_adc_decim/net244 ),
    .B(\u_adc_decim/comb2_r[10] ),
    .Y(\u_adc_decim/_0362_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1688_  (.A1(\u_adc_decim/net244 ),
    .A2(\u_adc_decim/_0361_ ),
    .B1(\u_adc_decim/_0362_ ),
    .Y(\u_adc_decim/_0086_ ));
 sky130_fd_sc_hd__nor2b_1 \u_adc_decim/_1689_  (.A(\u_adc_decim/_0750_ ),
    .B_N(\u_adc_decim/_0751_ ),
    .Y(\u_adc_decim/_0363_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1690_  (.A(\u_adc_decim/net172 ),
    .B(\u_adc_decim/_0363_ ),
    .Y(\u_adc_decim/_0364_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1691_  (.A(\u_adc_decim/net244 ),
    .B(\u_adc_decim/comb2_r[11] ),
    .Y(\u_adc_decim/_0365_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1692_  (.A1(\u_adc_decim/net244 ),
    .A2(\u_adc_decim/_0364_ ),
    .B1(\u_adc_decim/_0365_ ),
    .Y(\u_adc_decim/_0085_ ));
 sky130_fd_sc_hd__a21o_1 \u_adc_decim/_1693_  (.A1(\u_adc_decim/net199 ),
    .A2(\u_adc_decim/net228 ),
    .B1(\u_adc_decim/_0556_ ),
    .X(\u_adc_decim/_0557_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1694_  (.A(\u_adc_decim/_0749_ ),
    .B(\u_adc_decim/net169 ),
    .Y(\u_adc_decim/_0366_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1695_  (.A(\u_adc_decim/net244 ),
    .B(\u_adc_decim/comb2_r[12] ),
    .Y(\u_adc_decim/_0367_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1696_  (.A1(\u_adc_decim/net244 ),
    .A2(\u_adc_decim/_0366_ ),
    .B1(\u_adc_decim/_0367_ ),
    .Y(\u_adc_decim/_0084_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1697_  (.A(\u_adc_decim/net244 ),
    .B(\u_adc_decim/comb2_r[13] ),
    .Y(\u_adc_decim/_0368_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1698_  (.A(\u_adc_decim/comb1_r[13] ),
    .B(\u_adc_decim/diff2_d[13] ),
    .X(\u_adc_decim/_0369_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1699_  (.A(\u_adc_decim/net166 ),
    .B(\u_adc_decim/_0369_ ),
    .Y(\u_adc_decim/_0370_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1700_  (.A1(\u_adc_decim/net244 ),
    .A2(\u_adc_decim/_0370_ ),
    .B1(\u_adc_decim/_0368_ ),
    .Y(\u_adc_decim/_0083_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1701_  (.A(\u_adc_decim/_0748_ ),
    .B(\u_adc_decim/net162 ),
    .Y(\u_adc_decim/_0371_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1702_  (.A(\u_adc_decim/net244 ),
    .B(\u_adc_decim/comb2_r[14] ),
    .Y(\u_adc_decim/_0372_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1703_  (.A1(\u_adc_decim/net244 ),
    .A2(\u_adc_decim/_0371_ ),
    .B1(\u_adc_decim/_0372_ ),
    .Y(\u_adc_decim/_0082_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1704_  (.A(\u_adc_decim/diff3_d[5] ),
    .B(\u_adc_decim/_0486_ ),
    .Y(\u_adc_decim/_0558_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1705_  (.A(\u_adc_decim/net244 ),
    .B(\u_adc_decim/comb2_r[15] ),
    .Y(\u_adc_decim/_0373_ ));
 sky130_fd_sc_hd__nor2b_1 \u_adc_decim/_1706_  (.A(\u_adc_decim/_0745_ ),
    .B_N(\u_adc_decim/_0746_ ),
    .Y(\u_adc_decim/_0374_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1707_  (.A(\u_adc_decim/net159 ),
    .B(\u_adc_decim/_0374_ ),
    .Y(\u_adc_decim/_0375_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1708_  (.A1(\u_adc_decim/net244 ),
    .A2(\u_adc_decim/_0375_ ),
    .B1(\u_adc_decim/_0373_ ),
    .Y(\u_adc_decim/_0081_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1709_  (.A(\u_adc_decim/_0744_ ),
    .B(\u_adc_decim/net155 ),
    .Y(\u_adc_decim/_0376_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1710_  (.A(\u_adc_decim/strobe_d1 ),
    .B(\u_adc_decim/comb2_r[16] ),
    .Y(\u_adc_decim/_0377_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1711_  (.A1(\u_adc_decim/strobe_d1 ),
    .A2(\u_adc_decim/_0376_ ),
    .B1(\u_adc_decim/_0377_ ),
    .Y(\u_adc_decim/_0080_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1712_  (.A(\u_adc_decim/strobe_d1 ),
    .B(\u_adc_decim/comb2_r[17] ),
    .Y(\u_adc_decim/_0378_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1713_  (.A(\u_adc_decim/comb1_r[17] ),
    .B(\u_adc_decim/diff2_d[17] ),
    .X(\u_adc_decim/_0379_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1714_  (.A(\u_adc_decim/net152 ),
    .B(\u_adc_decim/_0379_ ),
    .Y(\u_adc_decim/_0380_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1715_  (.A(\u_adc_decim/net242 ),
    .B(\u_adc_decim/_0485_ ),
    .Y(\u_adc_decim/_0559_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1716_  (.A1(\u_adc_decim/strobe_d1 ),
    .A2(\u_adc_decim/_0380_ ),
    .B1(\u_adc_decim/_0378_ ),
    .Y(\u_adc_decim/_0079_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1717_  (.A(\u_adc_decim/_0743_ ),
    .B(\u_adc_decim/net151 ),
    .Y(\u_adc_decim/_0381_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1718_  (.A(\u_adc_decim/strobe_d1 ),
    .B(\u_adc_decim/comb2_r[18] ),
    .Y(\u_adc_decim/_0382_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1719_  (.A1(\u_adc_decim/strobe_d1 ),
    .A2(\u_adc_decim/_0381_ ),
    .B1(\u_adc_decim/_0382_ ),
    .Y(\u_adc_decim/_0078_ ));
 sky130_fd_sc_hd__nor2b_1 \u_adc_decim/_1720_  (.A(\u_adc_decim/_0740_ ),
    .B_N(\u_adc_decim/_0741_ ),
    .Y(\u_adc_decim/_0383_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1721_  (.A(\u_adc_decim/net148 ),
    .B(\u_adc_decim/_0383_ ),
    .Y(\u_adc_decim/_0384_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1722_  (.A(\u_adc_decim/strobe_d1 ),
    .B(\u_adc_decim/comb2_r[19] ),
    .Y(\u_adc_decim/_0385_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1723_  (.A1(\u_adc_decim/strobe_d1 ),
    .A2(\u_adc_decim/_0384_ ),
    .B1(\u_adc_decim/_0385_ ),
    .Y(\u_adc_decim/_0077_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1724_  (.A(\u_adc_decim/_0739_ ),
    .B(\u_adc_decim/net145 ),
    .Y(\u_adc_decim/_0386_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1725_  (.A(\u_adc_decim/strobe_d1 ),
    .B(\u_adc_decim/comb2_r[20] ),
    .Y(\u_adc_decim/_0387_ ));
 sky130_fd_sc_hd__o22ai_1 \u_adc_decim/_1726_  (.A1(\u_adc_decim/diff3_d[5] ),
    .A2(\u_adc_decim/_0486_ ),
    .B1(\u_adc_decim/diff3_d[6] ),
    .B2(\u_adc_decim/_0487_ ),
    .Y(\u_adc_decim/_0560_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1727_  (.A1(\u_adc_decim/strobe_d1 ),
    .A2(\u_adc_decim/_0386_ ),
    .B1(\u_adc_decim/_0387_ ),
    .Y(\u_adc_decim/_0076_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1728_  (.A(\u_adc_decim/strobe_d1 ),
    .B(\u_adc_decim/comb2_r[21] ),
    .Y(\u_adc_decim/_0388_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1729_  (.A(\u_adc_decim/comb1_r[21] ),
    .B(\u_adc_decim/diff2_d[21] ),
    .X(\u_adc_decim/_0389_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1730_  (.A(\u_adc_decim/net142 ),
    .B(\u_adc_decim/_0389_ ),
    .Y(\u_adc_decim/_0390_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1731_  (.A1(\u_adc_decim/strobe_d1 ),
    .A2(\u_adc_decim/_0390_ ),
    .B1(\u_adc_decim/_0388_ ),
    .Y(\u_adc_decim/_0075_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1732_  (.A(\u_adc_decim/_0738_ ),
    .B(\u_adc_decim/net138 ),
    .Y(\u_adc_decim/_0391_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1733_  (.A(\u_adc_decim/strobe_d1 ),
    .B(\u_adc_decim/comb2_r[22] ),
    .Y(\u_adc_decim/_0392_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1734_  (.A1(\u_adc_decim/strobe_d1 ),
    .A2(\u_adc_decim/_0391_ ),
    .B1(\u_adc_decim/_0392_ ),
    .Y(\u_adc_decim/_0074_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1735_  (.A(\u_adc_decim/comb2_r[23] ),
    .B(\u_adc_decim/strobe_d1 ),
    .Y(\u_adc_decim/_0393_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1736_  (.A(\u_adc_decim/comb1_r[23] ),
    .B(\u_adc_decim/diff2_d[23] ),
    .Y(\u_adc_decim/_0394_ ));
 sky130_fd_sc_hd__clkinv_1 \u_adc_decim/_1737_  (.A(\u_adc_decim/diff3_d[8] ),
    .Y(\u_adc_decim/_0489_ ));
 sky130_fd_sc_hd__a31oi_1 \u_adc_decim/_1738_  (.A1(\u_adc_decim/_0557_ ),
    .A2(\u_adc_decim/_0558_ ),
    .A3(\u_adc_decim/_0559_ ),
    .B1(\u_adc_decim/_0560_ ),
    .Y(\u_adc_decim/_0561_ ));
 sky130_fd_sc_hd__xnor2_2 \u_adc_decim/_1739_  (.A(\u_adc_decim/net136 ),
    .B(\u_adc_decim/_0394_ ),
    .Y(\u_adc_decim/_0395_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1740_  (.A1(\u_adc_decim/strobe_d1 ),
    .A2(\u_adc_decim/_0395_ ),
    .B1(\u_adc_decim/_0393_ ),
    .Y(\u_adc_decim/_0073_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1741_  (.A(\u_adc_decim/net225 ),
    .B(\u_adc_decim/_0255_ ),
    .Y(\u_adc_decim/_0072_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1742_  (.A(\u_adc_decim/_0702_ ),
    .B(\u_adc_decim/net200 ),
    .Y(\u_adc_decim/_0396_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1743_  (.A(\u_adc_decim/net14 ),
    .B(\u_adc_decim/net224 ),
    .Y(\u_adc_decim/_0397_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1744_  (.A1(\u_adc_decim/net14 ),
    .A2(\u_adc_decim/_0396_ ),
    .B1(\u_adc_decim/_0397_ ),
    .Y(\u_adc_decim/_0071_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1745_  (.A(\u_adc_decim/_0704_ ),
    .B(\u_adc_decim/_0705_ ),
    .Y(\u_adc_decim/_0398_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1746_  (.A(\u_adc_decim/net14 ),
    .B(\u_adc_decim/net222 ),
    .Y(\u_adc_decim/_0399_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1747_  (.A1(\u_adc_decim/net14 ),
    .A2(\u_adc_decim/_0398_ ),
    .B1(\u_adc_decim/_0399_ ),
    .Y(\u_adc_decim/_0070_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1748_  (.A(\u_adc_decim/net14 ),
    .B(\u_adc_decim/net221 ),
    .Y(\u_adc_decim/_0400_ ));
 sky130_fd_sc_hd__a21oi_2 \u_adc_decim/_1749_  (.A1(\u_adc_decim/net241 ),
    .A2(\u_adc_decim/_0487_ ),
    .B1(\u_adc_decim/_0561_ ),
    .Y(\u_adc_decim/_0562_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1750_  (.A(\u_adc_decim/int2[3] ),
    .B(\u_adc_decim/net221 ),
    .X(\u_adc_decim/_0401_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1751_  (.A(\u_adc_decim/_0706_ ),
    .B(\u_adc_decim/_0401_ ),
    .Y(\u_adc_decim/_0402_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1752_  (.A1(\u_adc_decim/net14 ),
    .A2(\u_adc_decim/_0402_ ),
    .B1(\u_adc_decim/_0400_ ),
    .Y(\u_adc_decim/_0069_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1753_  (.A(\u_adc_decim/_0700_ ),
    .B(\u_adc_decim/_0707_ ),
    .Y(\u_adc_decim/_0403_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1754_  (.A(\u_adc_decim/net14 ),
    .B(\u_adc_decim/net220 ),
    .Y(\u_adc_decim/_0404_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1755_  (.A1(\u_adc_decim/net14 ),
    .A2(\u_adc_decim/_0403_ ),
    .B1(\u_adc_decim/_0404_ ),
    .Y(\u_adc_decim/_0068_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1756_  (.A(\u_adc_decim/_0708_ ),
    .B(\u_adc_decim/_0709_ ),
    .Y(\u_adc_decim/_0405_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1757_  (.A(\u_adc_decim/net14 ),
    .B(\u_adc_decim/net219 ),
    .Y(\u_adc_decim/_0406_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1758_  (.A1(\u_adc_decim/net14 ),
    .A2(\u_adc_decim/_0405_ ),
    .B1(\u_adc_decim/_0406_ ),
    .Y(\u_adc_decim/_0067_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1759_  (.A(\u_adc_decim/_0699_ ),
    .B(\u_adc_decim/_0710_ ),
    .Y(\u_adc_decim/_0407_ ));
 sky130_fd_sc_hd__maj3_1 \u_adc_decim/_1760_  (.A(\u_adc_decim/_0488_ ),
    .B(\u_adc_decim/_0562_ ),
    .C(\u_adc_decim/comb2_r[7] ),
    .X(\u_adc_decim/_0563_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1761_  (.A(\u_adc_decim/net14 ),
    .B(\u_adc_decim/net218 ),
    .Y(\u_adc_decim/_0408_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1762_  (.A1(\u_adc_decim/net14 ),
    .A2(\u_adc_decim/_0407_ ),
    .B1(\u_adc_decim/_0408_ ),
    .Y(\u_adc_decim/_0066_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1763_  (.A(\u_adc_decim/int2[7] ),
    .B(\u_adc_decim/net217 ),
    .Y(\u_adc_decim/_0409_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1764_  (.A(\u_adc_decim/_0711_ ),
    .B(\u_adc_decim/_0409_ ),
    .Y(\u_adc_decim/_0410_ ));
 sky130_fd_sc_hd__mux2_1 \u_adc_decim/_1765_  (.A0(\u_adc_decim/net217 ),
    .A1(\u_adc_decim/_0410_ ),
    .S(\u_adc_decim/net14 ),
    .X(\u_adc_decim/_0065_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1766_  (.A(\u_adc_decim/_0698_ ),
    .B(\u_adc_decim/_0712_ ),
    .Y(\u_adc_decim/_0411_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1767_  (.A(\u_adc_decim/net14 ),
    .B(\u_adc_decim/_0411_ ),
    .Y(\u_adc_decim/_0412_ ));
 sky130_fd_sc_hd__o21ai_0 \u_adc_decim/_1768_  (.A1(\u_adc_decim/net14 ),
    .A2(\u_adc_decim/_0517_ ),
    .B1(\u_adc_decim/_0412_ ),
    .Y(\u_adc_decim/_0064_ ));
 sky130_fd_sc_hd__nor3_1 \u_adc_decim/_1769_  (.A(\u_adc_decim/_0697_ ),
    .B(\u_adc_decim/_0713_ ),
    .C(\u_adc_decim/_0714_ ),
    .Y(\u_adc_decim/_0413_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1770_  (.A(\u_adc_decim/net14 ),
    .B(\u_adc_decim/_0715_ ),
    .Y(\u_adc_decim/_0414_ ));
 sky130_fd_sc_hd__maj3_1 \u_adc_decim/_1771_  (.A(\u_adc_decim/_0489_ ),
    .B(\u_adc_decim/_0563_ ),
    .C(\u_adc_decim/comb2_r[8] ),
    .X(\u_adc_decim/_0564_ ));
 sky130_fd_sc_hd__o22ai_1 \u_adc_decim/_1772_  (.A1(\u_adc_decim/net14 ),
    .A2(\u_adc_decim/net206 ),
    .B1(\u_adc_decim/_0413_ ),
    .B2(\u_adc_decim/_0414_ ),
    .Y(\u_adc_decim/_0063_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1773_  (.A(\u_adc_decim/_0695_ ),
    .B(\u_adc_decim/net180 ),
    .Y(\u_adc_decim/_0415_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1774_  (.A(\u_adc_decim/net14 ),
    .B(\u_adc_decim/net214 ),
    .Y(\u_adc_decim/_0416_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1775_  (.A1(\u_adc_decim/net14 ),
    .A2(\u_adc_decim/_0415_ ),
    .B1(\u_adc_decim/_0416_ ),
    .Y(\u_adc_decim/_0062_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1776_  (.A(\u_adc_decim/int2[11] ),
    .B(\u_adc_decim/int3[11] ),
    .X(\u_adc_decim/_0417_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1777_  (.A(\u_adc_decim/_0717_ ),
    .B(\u_adc_decim/_0417_ ),
    .Y(\u_adc_decim/_0418_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1778_  (.A(\u_adc_decim/net14 ),
    .B(\u_adc_decim/int3[11] ),
    .Y(\u_adc_decim/_0419_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1779_  (.A1(\u_adc_decim/net14 ),
    .A2(\u_adc_decim/_0418_ ),
    .B1(\u_adc_decim/_0419_ ),
    .Y(\u_adc_decim/_0061_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1780_  (.A(\u_adc_decim/_0694_ ),
    .B(\u_adc_decim/_0718_ ),
    .Y(\u_adc_decim/_0420_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1781_  (.A(\u_adc_decim/net13 ),
    .B(\u_adc_decim/int3[12] ),
    .Y(\u_adc_decim/_0421_ ));
 sky130_fd_sc_hd__maj3_1 \u_adc_decim/_1782_  (.A(\u_adc_decim/_0490_ ),
    .B(\u_adc_decim/_0564_ ),
    .C(\u_adc_decim/comb2_r[9] ),
    .X(\u_adc_decim/_0565_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1783_  (.A1(\u_adc_decim/net13 ),
    .A2(\u_adc_decim/_0420_ ),
    .B1(\u_adc_decim/_0421_ ),
    .Y(\u_adc_decim/_0060_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1784_  (.A(\u_adc_decim/_0719_ ),
    .B(\u_adc_decim/_0720_ ),
    .Y(\u_adc_decim/_0422_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1785_  (.A(\u_adc_decim/net13 ),
    .B(\u_adc_decim/_0721_ ),
    .Y(\u_adc_decim/_0423_ ));
 sky130_fd_sc_hd__o22ai_1 \u_adc_decim/_1786_  (.A1(\u_adc_decim/net13 ),
    .A2(\u_adc_decim/_0521_ ),
    .B1(\u_adc_decim/_0422_ ),
    .B2(\u_adc_decim/_0423_ ),
    .Y(\u_adc_decim/_0059_ ));
 sky130_fd_sc_hd__and2_0 \u_adc_decim/_1787_  (.A(\u_adc_decim/_0666_ ),
    .B(\u_adc_decim/_0667_ ),
    .X(\u_adc_decim/_0424_ ));
 sky130_fd_sc_hd__o21ai_0 \u_adc_decim/_1788_  (.A1(\u_adc_decim/_0668_ ),
    .A2(\u_adc_decim/_0424_ ),
    .B1(\u_adc_decim/_0721_ ),
    .Y(\u_adc_decim/_0425_ ));
 sky130_fd_sc_hd__nand3_1 \u_adc_decim/_1789_  (.A(\u_adc_decim/net13 ),
    .B(\u_adc_decim/_0722_ ),
    .C(\u_adc_decim/_0425_ ),
    .Y(\u_adc_decim/_0426_ ));
 sky130_fd_sc_hd__o21ai_0 \u_adc_decim/_1790_  (.A1(\u_adc_decim/net13 ),
    .A2(\u_adc_decim/_0522_ ),
    .B1(\u_adc_decim/_0426_ ),
    .Y(\u_adc_decim/_0058_ ));
 sky130_fd_sc_hd__and2_0 \u_adc_decim/_1791_  (.A(\u_adc_decim/_0693_ ),
    .B(\u_adc_decim/_0722_ ),
    .X(\u_adc_decim/_0427_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1792_  (.A(\u_adc_decim/net13 ),
    .B(\u_adc_decim/net163 ),
    .Y(\u_adc_decim/_0428_ ));
 sky130_fd_sc_hd__a21oi_2 \u_adc_decim/_1793_  (.A1(\u_adc_decim/_0565_ ),
    .A2(\u_adc_decim/_0550_ ),
    .B1(\u_adc_decim/_0549_ ),
    .Y(\u_adc_decim/_0566_ ));
 sky130_fd_sc_hd__o22ai_1 \u_adc_decim/_1794_  (.A1(\u_adc_decim/net13 ),
    .A2(\u_adc_decim/_0523_ ),
    .B1(\u_adc_decim/_0427_ ),
    .B2(\u_adc_decim/_0428_ ),
    .Y(\u_adc_decim/_0057_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1795_  (.A(\u_adc_decim/_0692_ ),
    .B(\u_adc_decim/net163 ),
    .Y(\u_adc_decim/_0429_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1796_  (.A(\u_adc_decim/net13 ),
    .B(\u_adc_decim/int3[16] ),
    .Y(\u_adc_decim/_0430_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1797_  (.A1(\u_adc_decim/net13 ),
    .A2(\u_adc_decim/_0429_ ),
    .B1(\u_adc_decim/_0430_ ),
    .Y(\u_adc_decim/_0056_ ));
 sky130_fd_sc_hd__o21a_1 \u_adc_decim/_1798_  (.A1(\u_adc_decim/_0692_ ),
    .A2(\u_adc_decim/net163 ),
    .B1(\u_adc_decim/_0690_ ),
    .X(\u_adc_decim/_0431_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1799_  (.A(\u_adc_decim/net13 ),
    .B(\u_adc_decim/_0724_ ),
    .Y(\u_adc_decim/_0432_ ));
 sky130_fd_sc_hd__o22ai_1 \u_adc_decim/_1800_  (.A1(\u_adc_decim/net13 ),
    .A2(\u_adc_decim/_0525_ ),
    .B1(\u_adc_decim/_0431_ ),
    .B2(\u_adc_decim/_0432_ ),
    .Y(\u_adc_decim/_0055_ ));
 sky130_fd_sc_hd__and2_0 \u_adc_decim/_1801_  (.A(\u_adc_decim/_0689_ ),
    .B(\u_adc_decim/_0724_ ),
    .X(\u_adc_decim/_0433_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1802_  (.A(\u_adc_decim/net13 ),
    .B(\u_adc_decim/net156 ),
    .Y(\u_adc_decim/_0434_ ));
 sky130_fd_sc_hd__o22ai_1 \u_adc_decim/_1803_  (.A1(\u_adc_decim/net13 ),
    .A2(\u_adc_decim/_0526_ ),
    .B1(\u_adc_decim/_0433_ ),
    .B2(\u_adc_decim/_0434_ ),
    .Y(\u_adc_decim/_0054_ ));
 sky130_fd_sc_hd__maj3_2 \u_adc_decim/_1804_  (.A(\u_adc_decim/diff3_d[11] ),
    .B(\u_adc_decim/_0566_ ),
    .C(\u_adc_decim/_0491_ ),
    .X(\u_adc_decim/_0567_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1805_  (.A(\u_adc_decim/_0688_ ),
    .B(\u_adc_decim/net156 ),
    .Y(\u_adc_decim/_0435_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1806_  (.A(\u_adc_decim/net13 ),
    .B(\u_adc_decim/int3[19] ),
    .Y(\u_adc_decim/_0436_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1807_  (.A1(\u_adc_decim/net13 ),
    .A2(\u_adc_decim/_0435_ ),
    .B1(\u_adc_decim/_0436_ ),
    .Y(\u_adc_decim/_0053_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1808_  (.A(\u_adc_decim/_0687_ ),
    .B(\u_adc_decim/_0726_ ),
    .X(\u_adc_decim/_0437_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1809_  (.A(adc_en),
    .B(\u_adc_decim/int3[20] ),
    .Y(\u_adc_decim/_0438_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1810_  (.A1(adc_en),
    .A2(\u_adc_decim/_0437_ ),
    .B1(\u_adc_decim/_0438_ ),
    .Y(\u_adc_decim/_0052_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1811_  (.A(\u_adc_decim/_0686_ ),
    .B(\u_adc_decim/_0727_ ),
    .X(\u_adc_decim/_0439_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1812_  (.A(adc_en),
    .B(\u_adc_decim/int3[21] ),
    .Y(\u_adc_decim/_0440_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1813_  (.A1(adc_en),
    .A2(\u_adc_decim/_0439_ ),
    .B1(\u_adc_decim/_0440_ ),
    .Y(\u_adc_decim/_0051_ ));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 \u_adc_decim/_1814_  (.A(\u_adc_decim/_0730_ ),
    .SLEEP(\u_adc_decim/_0728_ ),
    .X(\u_adc_decim/_0441_ ));
 sky130_fd_sc_hd__maj3_2 \u_adc_decim/_1815_  (.A(\u_adc_decim/diff3_d[12] ),
    .B(\u_adc_decim/_0567_ ),
    .C(\u_adc_decim/_0492_ ),
    .X(\u_adc_decim/_0568_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1816_  (.A(adc_en),
    .B(\u_adc_decim/_0731_ ),
    .Y(\u_adc_decim/_0442_ ));
 sky130_fd_sc_hd__o22ai_1 \u_adc_decim/_1817_  (.A1(adc_en),
    .A2(\u_adc_decim/_0530_ ),
    .B1(\u_adc_decim/_0441_ ),
    .B2(\u_adc_decim/_0442_ ),
    .Y(\u_adc_decim/_0050_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1818_  (.A(\u_adc_decim/_0684_ ),
    .B(\u_adc_decim/_0731_ ),
    .Y(\u_adc_decim/_0443_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1819_  (.A(adc_en),
    .B(\u_adc_decim/int3[23] ),
    .Y(\u_adc_decim/_0444_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1820_  (.A1(adc_en),
    .A2(\u_adc_decim/_0443_ ),
    .B1(\u_adc_decim/_0444_ ),
    .Y(\u_adc_decim/_0049_ ));
 sky130_fd_sc_hd__mux2_1 \u_adc_decim/_1821_  (.A0(\u_adc_decim/net213 ),
    .A1(\u_adc_decim/net240 ),
    .S(\u_adc_decim/strobe_d1 ),
    .X(\u_adc_decim/_0048_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1822_  (.A(\u_adc_decim/strobe_d1 ),
    .B(\u_adc_decim/net212 ),
    .Y(\u_adc_decim/_0445_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1823_  (.A1(\u_adc_decim/strobe_d1 ),
    .A2(\u_adc_decim/net201 ),
    .B1(\u_adc_decim/_0445_ ),
    .Y(\u_adc_decim/_0047_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1824_  (.A(\u_adc_decim/strobe_d1 ),
    .B(\u_adc_decim/net238 ),
    .Y(\u_adc_decim/_0446_ ));
 sky130_fd_sc_hd__o21ai_0 \u_adc_decim/_1825_  (.A1(\u_adc_decim/strobe_d1 ),
    .A2(\u_adc_decim/_0532_ ),
    .B1(\u_adc_decim/_0446_ ),
    .Y(\u_adc_decim/_0046_ ));
 sky130_fd_sc_hd__maj3_2 \u_adc_decim/_1826_  (.A(\u_adc_decim/diff3_d[13] ),
    .B(\u_adc_decim/_0568_ ),
    .C(\u_adc_decim/_0493_ ),
    .X(\u_adc_decim/_0569_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1827_  (.A(\u_adc_decim/strobe_d1 ),
    .B(\u_adc_decim/net237 ),
    .Y(\u_adc_decim/_0447_ ));
 sky130_fd_sc_hd__o21ai_0 \u_adc_decim/_1828_  (.A1(\u_adc_decim/strobe_d1 ),
    .A2(\u_adc_decim/_0533_ ),
    .B1(\u_adc_decim/_0447_ ),
    .Y(\u_adc_decim/_0045_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1829_  (.A(\u_adc_decim/strobe_d1 ),
    .B(\u_adc_decim/comb1_r[4] ),
    .Y(\u_adc_decim/_0448_ ));
 sky130_fd_sc_hd__o21ai_0 \u_adc_decim/_1830_  (.A1(\u_adc_decim/strobe_d1 ),
    .A2(\u_adc_decim/_0534_ ),
    .B1(\u_adc_decim/_0448_ ),
    .Y(\u_adc_decim/_0044_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1831_  (.A(\u_adc_decim/strobe_d1 ),
    .B(\u_adc_decim/comb1_r[5] ),
    .Y(\u_adc_decim/_0449_ ));
 sky130_fd_sc_hd__o21ai_0 \u_adc_decim/_1832_  (.A1(\u_adc_decim/strobe_d1 ),
    .A2(\u_adc_decim/_0535_ ),
    .B1(\u_adc_decim/_0449_ ),
    .Y(\u_adc_decim/_0043_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1833_  (.A(\u_adc_decim/net244 ),
    .B(\u_adc_decim/comb1_r[6] ),
    .Y(\u_adc_decim/_0450_ ));
 sky130_fd_sc_hd__o21ai_0 \u_adc_decim/_1834_  (.A1(\u_adc_decim/net244 ),
    .A2(\u_adc_decim/_0536_ ),
    .B1(\u_adc_decim/_0450_ ),
    .Y(\u_adc_decim/_0042_ ));
 sky130_fd_sc_hd__mux2_1 \u_adc_decim/_1835_  (.A0(\u_adc_decim/diff2_d[7] ),
    .A1(\u_adc_decim/comb1_r[7] ),
    .S(\u_adc_decim/net244 ),
    .X(\u_adc_decim/_0041_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1836_  (.A(\u_adc_decim/net244 ),
    .B(\u_adc_decim/diff2_d[8] ),
    .Y(\u_adc_decim/_0451_ ));
 sky130_fd_sc_hd__maj3_2 \u_adc_decim/_1837_  (.A(\u_adc_decim/diff3_d[14] ),
    .B(\u_adc_decim/_0569_ ),
    .C(\u_adc_decim/_0494_ ),
    .X(\u_adc_decim/_0570_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1838_  (.A1(\u_adc_decim/net244 ),
    .A2(\u_adc_decim/_0504_ ),
    .B1(\u_adc_decim/_0451_ ),
    .Y(\u_adc_decim/_0040_ ));
 sky130_fd_sc_hd__mux2_1 \u_adc_decim/_1839_  (.A0(\u_adc_decim/diff2_d[9] ),
    .A1(\u_adc_decim/comb1_r[9] ),
    .S(\u_adc_decim/net244 ),
    .X(\u_adc_decim/_0039_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1840_  (.A(\u_adc_decim/net244 ),
    .B(\u_adc_decim/comb1_r[10] ),
    .Y(\u_adc_decim/_0452_ ));
 sky130_fd_sc_hd__o21ai_0 \u_adc_decim/_1841_  (.A1(\u_adc_decim/net244 ),
    .A2(\u_adc_decim/_0537_ ),
    .B1(\u_adc_decim/_0452_ ),
    .Y(\u_adc_decim/_0038_ ));
 sky130_fd_sc_hd__mux2_1 \u_adc_decim/_1842_  (.A0(\u_adc_decim/diff2_d[11] ),
    .A1(\u_adc_decim/comb1_r[11] ),
    .S(\u_adc_decim/net244 ),
    .X(\u_adc_decim/_0037_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1843_  (.A(\u_adc_decim/diff2_d[12] ),
    .B(\u_adc_decim/net244 ),
    .Y(\u_adc_decim/_0453_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1844_  (.A1(\u_adc_decim/net244 ),
    .A2(\u_adc_decim/_0505_ ),
    .B1(\u_adc_decim/_0453_ ),
    .Y(\u_adc_decim/_0036_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1845_  (.A(\u_adc_decim/net244 ),
    .B(\u_adc_decim/diff2_d[13] ),
    .Y(\u_adc_decim/_0454_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1846_  (.A1(\u_adc_decim/net244 ),
    .A2(\u_adc_decim/_0506_ ),
    .B1(\u_adc_decim/_0454_ ),
    .Y(\u_adc_decim/_0035_ ));
 sky130_fd_sc_hd__mux2_1 \u_adc_decim/_1847_  (.A0(\u_adc_decim/diff2_d[14] ),
    .A1(\u_adc_decim/comb1_r[14] ),
    .S(\u_adc_decim/net244 ),
    .X(\u_adc_decim/_0034_ ));
 sky130_fd_sc_hd__clkinv_1 \u_adc_decim/_1848_  (.A(\u_adc_decim/diff3_d[9] ),
    .Y(\u_adc_decim/_0490_ ));
 sky130_fd_sc_hd__maj3_2 \u_adc_decim/_1849_  (.A(\u_adc_decim/diff3_d[15] ),
    .B(\u_adc_decim/_0570_ ),
    .C(\u_adc_decim/_0495_ ),
    .X(\u_adc_decim/_0571_ ));
 sky130_fd_sc_hd__mux2_1 \u_adc_decim/_1850_  (.A0(\u_adc_decim/diff2_d[15] ),
    .A1(\u_adc_decim/comb1_r[15] ),
    .S(\u_adc_decim/net244 ),
    .X(\u_adc_decim/_0033_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1851_  (.A(\u_adc_decim/net244 ),
    .B(\u_adc_decim/diff2_d[16] ),
    .Y(\u_adc_decim/_0455_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1852_  (.A1(\u_adc_decim/net244 ),
    .A2(\u_adc_decim/_0507_ ),
    .B1(\u_adc_decim/_0455_ ),
    .Y(\u_adc_decim/_0032_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1853_  (.A(\u_adc_decim/net244 ),
    .B(\u_adc_decim/diff2_d[17] ),
    .Y(\u_adc_decim/_0456_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1854_  (.A1(\u_adc_decim/net244 ),
    .A2(\u_adc_decim/_0508_ ),
    .B1(\u_adc_decim/_0456_ ),
    .Y(\u_adc_decim/_0031_ ));
 sky130_fd_sc_hd__mux2_1 \u_adc_decim/_1855_  (.A0(\u_adc_decim/diff2_d[18] ),
    .A1(\u_adc_decim/comb1_r[18] ),
    .S(\u_adc_decim/net244 ),
    .X(\u_adc_decim/_0030_ ));
 sky130_fd_sc_hd__mux2_1 \u_adc_decim/_1856_  (.A0(\u_adc_decim/diff2_d[19] ),
    .A1(\u_adc_decim/comb1_r[19] ),
    .S(\u_adc_decim/net244 ),
    .X(\u_adc_decim/_0029_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1857_  (.A(\u_adc_decim/net244 ),
    .B(\u_adc_decim/diff2_d[20] ),
    .Y(\u_adc_decim/_0457_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1858_  (.A1(\u_adc_decim/net244 ),
    .A2(\u_adc_decim/_0509_ ),
    .B1(\u_adc_decim/_0457_ ),
    .Y(\u_adc_decim/_0028_ ));
 sky130_fd_sc_hd__mux2_1 \u_adc_decim/_1859_  (.A0(\u_adc_decim/diff2_d[21] ),
    .A1(\u_adc_decim/comb1_r[21] ),
    .S(\u_adc_decim/net244 ),
    .X(\u_adc_decim/_0027_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1860_  (.A(\u_adc_decim/_0546_ ),
    .B(\u_adc_decim/_0571_ ),
    .Y(\u_adc_decim/_0572_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1861_  (.A(\u_adc_decim/net244 ),
    .B(\u_adc_decim/comb1_r[22] ),
    .Y(\u_adc_decim/_0458_ ));
 sky130_fd_sc_hd__o21ai_0 \u_adc_decim/_1862_  (.A1(\u_adc_decim/net244 ),
    .A2(\u_adc_decim/_0538_ ),
    .B1(\u_adc_decim/_0458_ ),
    .Y(\u_adc_decim/_0026_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1863_  (.A(\u_adc_decim/strobe_d1 ),
    .B(\u_adc_decim/comb1_r[23] ),
    .Y(\u_adc_decim/_0459_ ));
 sky130_fd_sc_hd__o21ai_0 \u_adc_decim/_1864_  (.A1(\u_adc_decim/strobe_d1 ),
    .A2(\u_adc_decim/_0539_ ),
    .B1(\u_adc_decim/_0459_ ),
    .Y(\u_adc_decim/_0025_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1865_  (.A1(\u_adc_decim/net14 ),
    .A2(adc_bs),
    .B1(\u_adc_decim/net210 ),
    .Y(\u_adc_decim/_0460_ ));
 sky130_fd_sc_hd__and3_1 \u_adc_decim/_1866_  (.A(\u_adc_decim/net14 ),
    .B(\u_adc_decim/net210 ),
    .C(adc_bs),
    .X(\u_adc_decim/_0461_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1867_  (.A(\u_adc_decim/_0460_ ),
    .B(\u_adc_decim/_0461_ ),
    .Y(\u_adc_decim/_0024_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1868_  (.A(\u_adc_decim/net208 ),
    .B(\u_adc_decim/_0461_ ),
    .X(\u_adc_decim/_0023_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1869_  (.A1(\u_adc_decim/net208 ),
    .A2(\u_adc_decim/_0461_ ),
    .B1(\u_adc_decim/net207 ),
    .Y(\u_adc_decim/_0462_ ));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 \u_adc_decim/_1870_  (.A(\u_adc_decim/net14 ),
    .SLEEP(\u_adc_decim/_0648_ ),
    .X(\u_adc_decim/_0463_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1871_  (.A1(\u_adc_decim/_0496_ ),
    .A2(\u_adc_decim/comb2_r[16] ),
    .B1(\u_adc_decim/_0572_ ),
    .Y(\u_adc_decim/_0573_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1872_  (.A(\u_adc_decim/_0462_ ),
    .B(\u_adc_decim/_0463_ ),
    .Y(\u_adc_decim/_0022_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1873_  (.A(\u_adc_decim/int1[3] ),
    .B(\u_adc_decim/_0463_ ),
    .X(\u_adc_decim/_0021_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1874_  (.A1(\u_adc_decim/int1[3] ),
    .A2(\u_adc_decim/_0463_ ),
    .B1(\u_adc_decim/int1[4] ),
    .Y(\u_adc_decim/_0464_ ));
 sky130_fd_sc_hd__and3_1 \u_adc_decim/_1875_  (.A(\u_adc_decim/int1[3] ),
    .B(\u_adc_decim/int1[4] ),
    .C(\u_adc_decim/_0463_ ),
    .X(\u_adc_decim/_0465_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1876_  (.A(\u_adc_decim/_0464_ ),
    .B(\u_adc_decim/_0465_ ),
    .Y(\u_adc_decim/_0020_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1877_  (.A(\u_adc_decim/int1[5] ),
    .B(\u_adc_decim/_0465_ ),
    .X(\u_adc_decim/_0019_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1878_  (.A1(\u_adc_decim/int1[5] ),
    .A2(\u_adc_decim/_0465_ ),
    .B1(\u_adc_decim/int1[6] ),
    .Y(\u_adc_decim/_0466_ ));
 sky130_fd_sc_hd__nor2b_1 \u_adc_decim/_1879_  (.A(\u_adc_decim/_0647_ ),
    .B_N(\u_adc_decim/_0463_ ),
    .Y(\u_adc_decim/_0467_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1880_  (.A(\u_adc_decim/_0466_ ),
    .B(\u_adc_decim/_0467_ ),
    .Y(\u_adc_decim/_0018_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1881_  (.A(\u_adc_decim/int1[7] ),
    .B(\u_adc_decim/_0467_ ),
    .X(\u_adc_decim/_0017_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1882_  (.A(\u_adc_decim/diff3_d[17] ),
    .B(\u_adc_decim/comb2_r[17] ),
    .X(\u_adc_decim/_0574_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1883_  (.A1(\u_adc_decim/int1[7] ),
    .A2(\u_adc_decim/_0467_ ),
    .B1(\u_adc_decim/int1[8] ),
    .Y(\u_adc_decim/_0468_ ));
 sky130_fd_sc_hd__and3_1 \u_adc_decim/_1884_  (.A(\u_adc_decim/int1[7] ),
    .B(\u_adc_decim/int1[8] ),
    .C(\u_adc_decim/_0467_ ),
    .X(\u_adc_decim/_0469_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1885_  (.A(\u_adc_decim/_0468_ ),
    .B(\u_adc_decim/_0469_ ),
    .Y(\u_adc_decim/_0016_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1886_  (.A(\u_adc_decim/int1[9] ),
    .B(\u_adc_decim/_0469_ ),
    .Y(\u_adc_decim/_0470_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1887_  (.A(\u_adc_decim/int1[9] ),
    .B(\u_adc_decim/_0469_ ),
    .X(\u_adc_decim/_0015_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1888_  (.A(\u_adc_decim/int1[10] ),
    .B(\u_adc_decim/_0470_ ),
    .Y(\u_adc_decim/_0014_ ));
 sky130_fd_sc_hd__nand2b_1 \u_adc_decim/_1889_  (.A_N(\u_adc_decim/_0643_ ),
    .B(\u_adc_decim/_0469_ ),
    .Y(\u_adc_decim/_0471_ ));
 sky130_fd_sc_hd__a31oi_1 \u_adc_decim/_1890_  (.A1(\u_adc_decim/int1[9] ),
    .A2(\u_adc_decim/int1[10] ),
    .A3(\u_adc_decim/_0469_ ),
    .B1(\u_adc_decim/int1[11] ),
    .Y(\u_adc_decim/_0472_ ));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 \u_adc_decim/_1891_  (.A(\u_adc_decim/_0471_ ),
    .SLEEP(\u_adc_decim/_0472_ ),
    .X(\u_adc_decim/_0013_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1892_  (.A(\u_adc_decim/int1[12] ),
    .B(\u_adc_decim/_0471_ ),
    .Y(\u_adc_decim/_0012_ ));
 sky130_fd_sc_hd__maj3_2 \u_adc_decim/_1893_  (.A(\u_adc_decim/diff3_d[17] ),
    .B(\u_adc_decim/_0573_ ),
    .C(\u_adc_decim/_0497_ ),
    .X(\u_adc_decim/_0575_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1894_  (.A(\u_adc_decim/_0645_ ),
    .B(\u_adc_decim/_0467_ ),
    .Y(\u_adc_decim/_0473_ ));
 sky130_fd_sc_hd__and3_1 \u_adc_decim/_1895_  (.A(\u_adc_decim/int1[13] ),
    .B(\u_adc_decim/_0645_ ),
    .C(\u_adc_decim/_0467_ ),
    .X(\u_adc_decim/_0474_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1896_  (.A(\u_adc_decim/int1[13] ),
    .B(\u_adc_decim/_0473_ ),
    .Y(\u_adc_decim/_0011_ ));
 sky130_fd_sc_hd__and2_0 \u_adc_decim/_1897_  (.A(\u_adc_decim/int1[14] ),
    .B(\u_adc_decim/_0474_ ),
    .X(\u_adc_decim/_0475_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1898_  (.A(\u_adc_decim/int1[14] ),
    .B(\u_adc_decim/_0474_ ),
    .X(\u_adc_decim/_0010_ ));
 sky130_fd_sc_hd__nand2_1 \u_adc_decim/_1899_  (.A(\u_adc_decim/int1[15] ),
    .B(\u_adc_decim/_0475_ ),
    .Y(\u_adc_decim/_0476_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1900_  (.A(\u_adc_decim/int1[15] ),
    .B(\u_adc_decim/_0475_ ),
    .X(\u_adc_decim/_0009_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1901_  (.A(\u_adc_decim/int1[16] ),
    .B(\u_adc_decim/_0476_ ),
    .Y(\u_adc_decim/_0008_ ));
 sky130_fd_sc_hd__nand4_1 \u_adc_decim/_1902_  (.A(\u_adc_decim/int1[15] ),
    .B(\u_adc_decim/int1[16] ),
    .C(\u_adc_decim/int1[17] ),
    .D(\u_adc_decim/_0475_ ),
    .Y(\u_adc_decim/_0477_ ));
 sky130_fd_sc_hd__a31oi_1 \u_adc_decim/_1903_  (.A1(\u_adc_decim/int1[15] ),
    .A2(\u_adc_decim/int1[16] ),
    .A3(\u_adc_decim/_0475_ ),
    .B1(\u_adc_decim/int1[17] ),
    .Y(\u_adc_decim/_0478_ ));
 sky130_fd_sc_hd__maj3_2 \u_adc_decim/_1904_  (.A(\u_adc_decim/diff3_d[18] ),
    .B(\u_adc_decim/_0575_ ),
    .C(\u_adc_decim/_0498_ ),
    .X(\u_adc_decim/_0576_ ));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 \u_adc_decim/_1905_  (.A(\u_adc_decim/_0477_ ),
    .SLEEP(\u_adc_decim/_0478_ ),
    .X(\u_adc_decim/_0007_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1906_  (.A(\u_adc_decim/int1[18] ),
    .B(\u_adc_decim/_0477_ ),
    .Y(\u_adc_decim/_0006_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1907_  (.A(\u_adc_decim/int1[19] ),
    .B(\u_adc_decim/_0653_ ),
    .Y(\u_adc_decim/_0005_ ));
 sky130_fd_sc_hd__xnor2_1 \u_adc_decim/_1908_  (.A(\u_adc_decim/int1[20] ),
    .B(\u_adc_decim/_0655_ ),
    .Y(\u_adc_decim/_0004_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1909_  (.A(\u_adc_decim/int1[21] ),
    .B(\u_adc_decim/_0656_ ),
    .Y(\u_adc_decim/_0479_ ));
 sky130_fd_sc_hd__nor2_1 \u_adc_decim/_1910_  (.A(\u_adc_decim/_0657_ ),
    .B(\u_adc_decim/_0479_ ),
    .Y(\u_adc_decim/_0003_ ));
 sky130_fd_sc_hd__xor2_1 \u_adc_decim/_1911_  (.A(\u_adc_decim/int1[22] ),
    .B(\u_adc_decim/_0657_ ),
    .X(\u_adc_decim/_0002_ ));
 sky130_fd_sc_hd__a21oi_1 \u_adc_decim/_1912_  (.A1(\u_adc_decim/int1[22] ),
    .A2(\u_adc_decim/_0657_ ),
    .B1(\u_adc_decim/int1[23] ),
    .Y(\u_adc_decim/_0480_ ));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 \u_adc_decim/_1913_  (.A(\u_adc_decim/_0658_ ),
    .SLEEP(\u_adc_decim/_0480_ ),
    .X(\u_adc_decim/_0001_ ));
 sky130_fd_sc_hd__maj3_2 \u_adc_decim/_1914_  (.A(\u_adc_decim/diff3_d[19] ),
    .B(\u_adc_decim/_0576_ ),
    .C(\u_adc_decim/_0499_ ),
    .X(\u_adc_decim/_0577_ ));
 sky130_fd_sc_hd__maj3_2 \u_adc_decim/_1915_  (.A(\u_adc_decim/diff3_d[20] ),
    .B(\u_adc_decim/_0577_ ),
    .C(\u_adc_decim/_0500_ ),
    .X(\u_adc_decim/_0578_ ));
 sky130_fd_sc_hd__maj3_2 \u_adc_decim/_1916_  (.A(\u_adc_decim/diff3_d[21] ),
    .B(\u_adc_decim/_0578_ ),
    .C(\u_adc_decim/_0501_ ),
    .X(\u_adc_decim/_0579_ ));
 sky130_fd_sc_hd__maj3_2 \u_adc_decim/_1917_  (.A(\u_adc_decim/diff3_d[22] ),
    .B(\u_adc_decim/_0579_ ),
    .C(\u_adc_decim/_0502_ ),
    .X(\u_adc_decim/_0580_ ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1918_  (.CLK(clknet_5_26__leaf_clk),
    .D(\u_adc_decim/net243 ),
    .RESET_B(net251),
    .Q(adc_valid));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1919_  (.CLK(clknet_5_17__leaf_clk),
    .D(\u_adc_decim/_0000_ ),
    .RESET_B(\u_adc_decim/net249 ),
    .Q(\u_adc_decim/strobe_d1 ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1920_  (.CLK(clknet_5_25__leaf_clk),
    .D(\u_adc_decim/strobe_d1 ),
    .RESET_B(\u_adc_decim/net249 ),
    .Q(\u_adc_decim/strobe_d2 ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1921_  (.CLK(clknet_5_20__leaf_clk),
    .D(\u_adc_decim/_0214_ ),
    .RESET_B(net251),
    .Q(\u_adc_decim/diff3_d[0] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1922_  (.CLK(clknet_5_22__leaf_clk),
    .D(\u_adc_decim/_0213_ ),
    .RESET_B(net251),
    .Q(\u_adc_decim/diff3_d[1] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1923_  (.CLK(clknet_5_23__leaf_clk),
    .D(\u_adc_decim/_0212_ ),
    .RESET_B(net251),
    .Q(\u_adc_decim/diff3_d[2] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1924_  (.CLK(clknet_5_23__leaf_clk),
    .D(\u_adc_decim/_0211_ ),
    .RESET_B(net251),
    .Q(\u_adc_decim/diff3_d[3] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1925_  (.CLK(clknet_5_22__leaf_clk),
    .D(\u_adc_decim/_0210_ ),
    .RESET_B(net251),
    .Q(\u_adc_decim/diff3_d[4] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1926_  (.CLK(clknet_5_28__leaf_clk),
    .D(\u_adc_decim/_0209_ ),
    .RESET_B(\u_adc_decim/net249 ),
    .Q(\u_adc_decim/diff3_d[5] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1927_  (.CLK(clknet_5_19__leaf_clk),
    .D(\u_adc_decim/_0208_ ),
    .RESET_B(\u_adc_decim/net249 ),
    .Q(\u_adc_decim/diff3_d[6] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1928_  (.CLK(clknet_5_13__leaf_clk),
    .D(\u_adc_decim/_0207_ ),
    .RESET_B(\u_adc_decim/net248 ),
    .Q(\u_adc_decim/diff3_d[7] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1929_  (.CLK(clknet_5_13__leaf_clk),
    .D(\u_adc_decim/_0206_ ),
    .RESET_B(\u_adc_decim/net248 ),
    .Q(\u_adc_decim/diff3_d[8] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1930_  (.CLK(clknet_5_15__leaf_clk),
    .D(\u_adc_decim/_0205_ ),
    .RESET_B(\u_adc_decim/net246 ),
    .Q(\u_adc_decim/diff3_d[9] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1931_  (.CLK(clknet_5_14__leaf_clk),
    .D(\u_adc_decim/_0204_ ),
    .RESET_B(\u_adc_decim/net246 ),
    .Q(\u_adc_decim/diff3_d[10] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1932_  (.CLK(clknet_5_15__leaf_clk),
    .D(\u_adc_decim/_0203_ ),
    .RESET_B(\u_adc_decim/net246 ),
    .Q(\u_adc_decim/diff3_d[11] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1933_  (.CLK(clknet_5_14__leaf_clk),
    .D(\u_adc_decim/_0202_ ),
    .RESET_B(\u_adc_decim/net246 ),
    .Q(\u_adc_decim/diff3_d[12] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1934_  (.CLK(clknet_5_14__leaf_clk),
    .D(\u_adc_decim/_0201_ ),
    .RESET_B(\u_adc_decim/net246 ),
    .Q(\u_adc_decim/diff3_d[13] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1935_  (.CLK(clknet_5_15__leaf_clk),
    .D(\u_adc_decim/_0200_ ),
    .RESET_B(\u_adc_decim/net248 ),
    .Q(\u_adc_decim/diff3_d[14] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1936_  (.CLK(clknet_5_13__leaf_clk),
    .D(\u_adc_decim/_0199_ ),
    .RESET_B(\u_adc_decim/net248 ),
    .Q(\u_adc_decim/diff3_d[15] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1937_  (.CLK(clknet_5_13__leaf_clk),
    .D(\u_adc_decim/_0198_ ),
    .RESET_B(\u_adc_decim/net248 ),
    .Q(\u_adc_decim/diff3_d[16] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1938_  (.CLK(clknet_5_13__leaf_clk),
    .D(\u_adc_decim/_0197_ ),
    .RESET_B(\u_adc_decim/net248 ),
    .Q(\u_adc_decim/diff3_d[17] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1939_  (.CLK(clknet_5_24__leaf_clk),
    .D(\u_adc_decim/_0196_ ),
    .RESET_B(\u_adc_decim/net248 ),
    .Q(\u_adc_decim/diff3_d[18] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1940_  (.CLK(clknet_5_24__leaf_clk),
    .D(\u_adc_decim/_0195_ ),
    .RESET_B(net251),
    .Q(\u_adc_decim/diff3_d[19] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1941_  (.CLK(clknet_5_26__leaf_clk),
    .D(\u_adc_decim/_0194_ ),
    .RESET_B(net251),
    .Q(\u_adc_decim/diff3_d[20] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1942_  (.CLK(clknet_5_26__leaf_clk),
    .D(\u_adc_decim/_0193_ ),
    .RESET_B(net251),
    .Q(\u_adc_decim/diff3_d[21] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1943_  (.CLK(clknet_5_24__leaf_clk),
    .D(\u_adc_decim/_0192_ ),
    .RESET_B(net251),
    .Q(\u_adc_decim/diff3_d[22] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1944_  (.CLK(clknet_5_24__leaf_clk),
    .D(\u_adc_decim/_0191_ ),
    .RESET_B(\u_adc_decim/net249 ),
    .Q(\u_adc_decim/diff3_d[23] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1945_  (.CLK(clknet_5_25__leaf_clk),
    .D(\u_adc_decim/_0223_ ),
    .RESET_B(\u_adc_decim/net249 ),
    .Q(\u_adc_decim/diff3_d[24] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1946_  (.CLK(clknet_5_20__leaf_clk),
    .D(\u_adc_decim/_0190_ ),
    .RESET_B(\u_adc_decim/net249 ),
    .Q(\u_adc_decim/osr_cnt[0] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1947_  (.CLK(clknet_5_21__leaf_clk),
    .D(\u_adc_decim/_0189_ ),
    .RESET_B(net251),
    .Q(\u_adc_decim/osr_cnt[1] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1948_  (.CLK(clknet_5_21__leaf_clk),
    .D(\u_adc_decim/_0188_ ),
    .RESET_B(net251),
    .Q(\u_adc_decim/osr_cnt[2] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1949_  (.CLK(clknet_5_21__leaf_clk),
    .D(\u_adc_decim/_0187_ ),
    .RESET_B(net251),
    .Q(\u_adc_decim/osr_cnt[3] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1950_  (.CLK(clknet_5_20__leaf_clk),
    .D(\u_adc_decim/_0186_ ),
    .RESET_B(\u_adc_decim/net249 ),
    .Q(\u_adc_decim/osr_cnt[4] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1951_  (.CLK(clknet_5_20__leaf_clk),
    .D(\u_adc_decim/_0185_ ),
    .RESET_B(\u_adc_decim/net249 ),
    .Q(\u_adc_decim/osr_cnt[5] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1952_  (.CLK(clknet_5_20__leaf_clk),
    .D(\u_adc_decim/_0184_ ),
    .RESET_B(\u_adc_decim/net249 ),
    .Q(\u_adc_decim/osr_cnt[6] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1953_  (.CLK(clknet_5_17__leaf_clk),
    .D(\u_adc_decim/_0215_ ),
    .RESET_B(\u_adc_decim/net249 ),
    .Q(\u_adc_decim/osr_cnt[7] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1954_  (.CLK(clknet_5_15__leaf_clk),
    .D(\u_adc_decim/_0183_ ),
    .RESET_B(\u_adc_decim/net248 ),
    .Q(adc_data[0]));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1955_  (.CLK(clknet_5_15__leaf_clk),
    .D(\u_adc_decim/_0182_ ),
    .RESET_B(net251),
    .Q(adc_data[1]));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1956_  (.CLK(clknet_5_26__leaf_clk),
    .D(\u_adc_decim/_0181_ ),
    .RESET_B(net251),
    .Q(adc_data[2]));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1957_  (.CLK(clknet_5_15__leaf_clk),
    .D(\u_adc_decim/_0180_ ),
    .RESET_B(\u_adc_decim/net246 ),
    .Q(adc_data[3]));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1958_  (.CLK(clknet_5_15__leaf_clk),
    .D(\u_adc_decim/_0179_ ),
    .RESET_B(\u_adc_decim/net246 ),
    .Q(adc_data[4]));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1959_  (.CLK(clknet_5_15__leaf_clk),
    .D(\u_adc_decim/_0178_ ),
    .RESET_B(\u_adc_decim/net246 ),
    .Q(adc_data[5]));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1960_  (.CLK(clknet_5_26__leaf_clk),
    .D(\u_adc_decim/_0177_ ),
    .RESET_B(net251),
    .Q(adc_data[6]));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1961_  (.CLK(clknet_5_26__leaf_clk),
    .D(\u_adc_decim/_0176_ ),
    .RESET_B(net251),
    .Q(adc_data[7]));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1962_  (.CLK(clknet_5_26__leaf_clk),
    .D(\u_adc_decim/_0175_ ),
    .RESET_B(\u_adc_decim/net248 ),
    .Q(adc_data[8]));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1963_  (.CLK(clknet_5_26__leaf_clk),
    .D(\u_adc_decim/_0174_ ),
    .RESET_B(net251),
    .Q(adc_data[9]));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1964_  (.CLK(clknet_5_26__leaf_clk),
    .D(\u_adc_decim/_0173_ ),
    .RESET_B(net251),
    .Q(adc_data[10]));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1965_  (.CLK(clknet_5_27__leaf_clk),
    .D(\u_adc_decim/_0172_ ),
    .RESET_B(net251),
    .Q(adc_data[11]));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1966_  (.CLK(clknet_5_26__leaf_clk),
    .D(\u_adc_decim/_0171_ ),
    .RESET_B(net251),
    .Q(adc_data[12]));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1967_  (.CLK(clknet_5_27__leaf_clk),
    .D(\u_adc_decim/_0170_ ),
    .RESET_B(net251),
    .Q(adc_data[13]));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1968_  (.CLK(clknet_5_27__leaf_clk),
    .D(\u_adc_decim/_0169_ ),
    .RESET_B(net250),
    .Q(adc_data[14]));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1969_  (.CLK(clknet_5_27__leaf_clk),
    .D(\u_adc_decim/_0224_ ),
    .RESET_B(net250),
    .Q(adc_data[15]));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1970_  (.CLK(clknet_5_20__leaf_clk),
    .D(\u_adc_decim/_0168_ ),
    .RESET_B(\u_adc_decim/net249 ),
    .Q(\u_adc_decim/comb1_r[0] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1971_  (.CLK(clknet_5_19__leaf_clk),
    .D(\u_adc_decim/_0167_ ),
    .RESET_B(\u_adc_decim/net249 ),
    .Q(\u_adc_decim/comb1_r[1] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1972_  (.CLK(clknet_5_19__leaf_clk),
    .D(\u_adc_decim/_0166_ ),
    .RESET_B(\u_adc_decim/net249 ),
    .Q(\u_adc_decim/comb1_r[2] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1973_  (.CLK(clknet_5_19__leaf_clk),
    .D(\u_adc_decim/_0165_ ),
    .RESET_B(\u_adc_decim/net249 ),
    .Q(\u_adc_decim/comb1_r[3] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1974_  (.CLK(clknet_5_24__leaf_clk),
    .D(\u_adc_decim/_0164_ ),
    .RESET_B(\u_adc_decim/net248 ),
    .Q(\u_adc_decim/comb1_r[4] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1975_  (.CLK(clknet_5_12__leaf_clk),
    .D(\u_adc_decim/_0163_ ),
    .RESET_B(\u_adc_decim/net248 ),
    .Q(\u_adc_decim/comb1_r[5] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1976_  (.CLK(clknet_5_12__leaf_clk),
    .D(\u_adc_decim/_0162_ ),
    .RESET_B(\u_adc_decim/net248 ),
    .Q(\u_adc_decim/comb1_r[6] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1977_  (.CLK(clknet_5_11__leaf_clk),
    .D(\u_adc_decim/_0161_ ),
    .RESET_B(\u_adc_decim/net245 ),
    .Q(\u_adc_decim/comb1_r[7] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1978_  (.CLK(clknet_5_11__leaf_clk),
    .D(\u_adc_decim/_0160_ ),
    .RESET_B(\u_adc_decim/net246 ),
    .Q(\u_adc_decim/comb1_r[8] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1979_  (.CLK(clknet_5_10__leaf_clk),
    .D(\u_adc_decim/_0159_ ),
    .RESET_B(\u_adc_decim/net246 ),
    .Q(\u_adc_decim/comb1_r[9] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1980_  (.CLK(clknet_5_11__leaf_clk),
    .D(\u_adc_decim/_0158_ ),
    .RESET_B(\u_adc_decim/net246 ),
    .Q(\u_adc_decim/comb1_r[10] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1981_  (.CLK(clknet_5_10__leaf_clk),
    .D(\u_adc_decim/_0157_ ),
    .RESET_B(\u_adc_decim/net246 ),
    .Q(\u_adc_decim/comb1_r[11] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1982_  (.CLK(clknet_5_11__leaf_clk),
    .D(\u_adc_decim/_0156_ ),
    .RESET_B(\u_adc_decim/net246 ),
    .Q(\u_adc_decim/comb1_r[12] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1983_  (.CLK(clknet_5_9__leaf_clk),
    .D(\u_adc_decim/_0155_ ),
    .RESET_B(\u_adc_decim/net245 ),
    .Q(\u_adc_decim/comb1_r[13] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1984_  (.CLK(clknet_5_12__leaf_clk),
    .D(\u_adc_decim/_0154_ ),
    .RESET_B(\u_adc_decim/net245 ),
    .Q(\u_adc_decim/comb1_r[14] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1985_  (.CLK(clknet_5_12__leaf_clk),
    .D(\u_adc_decim/_0153_ ),
    .RESET_B(\u_adc_decim/net248 ),
    .Q(\u_adc_decim/comb1_r[15] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1986_  (.CLK(clknet_5_6__leaf_clk),
    .D(\u_adc_decim/_0152_ ),
    .RESET_B(\u_adc_decim/net247 ),
    .Q(\u_adc_decim/comb1_r[16] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1987_  (.CLK(clknet_5_5__leaf_clk),
    .D(\u_adc_decim/_0151_ ),
    .RESET_B(\u_adc_decim/net247 ),
    .Q(\u_adc_decim/comb1_r[17] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1988_  (.CLK(clknet_5_7__leaf_clk),
    .D(\u_adc_decim/_0150_ ),
    .RESET_B(\u_adc_decim/net247 ),
    .Q(\u_adc_decim/comb1_r[18] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1989_  (.CLK(clknet_5_7__leaf_clk),
    .D(\u_adc_decim/_0149_ ),
    .RESET_B(\u_adc_decim/net247 ),
    .Q(\u_adc_decim/comb1_r[19] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1990_  (.CLK(clknet_5_18__leaf_clk),
    .D(\u_adc_decim/_0148_ ),
    .RESET_B(\u_adc_decim/net247 ),
    .Q(\u_adc_decim/comb1_r[20] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1991_  (.CLK(clknet_5_18__leaf_clk),
    .D(\u_adc_decim/_0147_ ),
    .RESET_B(\u_adc_decim/net247 ),
    .Q(\u_adc_decim/comb1_r[21] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1992_  (.CLK(clknet_5_18__leaf_clk),
    .D(\u_adc_decim/_0146_ ),
    .RESET_B(\u_adc_decim/net248 ),
    .Q(\u_adc_decim/comb1_r[22] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1993_  (.CLK(clknet_5_18__leaf_clk),
    .D(\u_adc_decim/_0145_ ),
    .RESET_B(\u_adc_decim/net248 ),
    .Q(\u_adc_decim/comb1_r[23] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1994_  (.CLK(clknet_5_19__leaf_clk),
    .D(\u_adc_decim/_0222_ ),
    .RESET_B(\u_adc_decim/net248 ),
    .Q(\u_adc_decim/comb1_r[24] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1995_  (.CLK(clknet_5_6__leaf_clk),
    .D(\u_adc_decim/_0144_ ),
    .RESET_B(\u_adc_decim/net245 ),
    .Q(\u_adc_decim/int2[0] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1996_  (.CLK(clknet_5_6__leaf_clk),
    .D(\u_adc_decim/_0143_ ),
    .RESET_B(\u_adc_decim/net245 ),
    .Q(\u_adc_decim/int2[1] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1997_  (.CLK(clknet_5_3__leaf_clk),
    .D(\u_adc_decim/_0142_ ),
    .RESET_B(\u_adc_decim/net245 ),
    .Q(\u_adc_decim/int2[2] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1998_  (.CLK(clknet_5_3__leaf_clk),
    .D(\u_adc_decim/_0141_ ),
    .RESET_B(\u_adc_decim/net245 ),
    .Q(\u_adc_decim/int2[3] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_1999_  (.CLK(clknet_5_3__leaf_clk),
    .D(\u_adc_decim/_0140_ ),
    .RESET_B(\u_adc_decim/net245 ),
    .Q(\u_adc_decim/int2[4] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2000_  (.CLK(clknet_5_3__leaf_clk),
    .D(\u_adc_decim/_0139_ ),
    .RESET_B(\u_adc_decim/net245 ),
    .Q(\u_adc_decim/int2[5] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2001_  (.CLK(clknet_5_8__leaf_clk),
    .D(\u_adc_decim/_0138_ ),
    .RESET_B(\u_adc_decim/net246 ),
    .Q(\u_adc_decim/int2[6] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2002_  (.CLK(clknet_5_10__leaf_clk),
    .D(\u_adc_decim/_0137_ ),
    .RESET_B(\u_adc_decim/net246 ),
    .Q(\u_adc_decim/int2[7] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2003_  (.CLK(clknet_5_10__leaf_clk),
    .D(\u_adc_decim/_0136_ ),
    .RESET_B(\u_adc_decim/net246 ),
    .Q(\u_adc_decim/int2[8] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2004_  (.CLK(clknet_5_10__leaf_clk),
    .D(\u_adc_decim/_0135_ ),
    .RESET_B(\u_adc_decim/net246 ),
    .Q(\u_adc_decim/int2[9] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2005_  (.CLK(clknet_5_8__leaf_clk),
    .D(\u_adc_decim/_0134_ ),
    .RESET_B(\u_adc_decim/net246 ),
    .Q(\u_adc_decim/int2[10] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2006_  (.CLK(clknet_5_8__leaf_clk),
    .D(\u_adc_decim/_0133_ ),
    .RESET_B(\u_adc_decim/net245 ),
    .Q(\u_adc_decim/int2[11] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2007_  (.CLK(clknet_5_0__leaf_clk),
    .D(\u_adc_decim/_0132_ ),
    .RESET_B(\u_adc_decim/net245 ),
    .Q(\u_adc_decim/int2[12] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2008_  (.CLK(clknet_5_0__leaf_clk),
    .D(\u_adc_decim/_0131_ ),
    .RESET_B(\u_adc_decim/net245 ),
    .Q(\u_adc_decim/int2[13] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2009_  (.CLK(clknet_5_1__leaf_clk),
    .D(\u_adc_decim/_0130_ ),
    .RESET_B(\u_adc_decim/net245 ),
    .Q(\u_adc_decim/int2[14] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2010_  (.CLK(clknet_5_1__leaf_clk),
    .D(\u_adc_decim/_0129_ ),
    .RESET_B(\u_adc_decim/net245 ),
    .Q(\u_adc_decim/int2[15] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2011_  (.CLK(clknet_5_1__leaf_clk),
    .D(\u_adc_decim/_0128_ ),
    .RESET_B(\u_adc_decim/net247 ),
    .Q(\u_adc_decim/int2[16] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2012_  (.CLK(clknet_5_4__leaf_clk),
    .D(\u_adc_decim/_0127_ ),
    .RESET_B(\u_adc_decim/net247 ),
    .Q(\u_adc_decim/int2[17] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2013_  (.CLK(clknet_5_4__leaf_clk),
    .D(\u_adc_decim/_0126_ ),
    .RESET_B(\u_adc_decim/net247 ),
    .Q(\u_adc_decim/int2[18] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2014_  (.CLK(clknet_5_5__leaf_clk),
    .D(\u_adc_decim/_0125_ ),
    .RESET_B(\u_adc_decim/net247 ),
    .Q(\u_adc_decim/int2[19] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2015_  (.CLK(clknet_5_5__leaf_clk),
    .D(\u_adc_decim/_0124_ ),
    .RESET_B(\u_adc_decim/net247 ),
    .Q(\u_adc_decim/int2[20] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2016_  (.CLK(clknet_5_16__leaf_clk),
    .D(\u_adc_decim/_0123_ ),
    .RESET_B(\u_adc_decim/net247 ),
    .Q(\u_adc_decim/int2[21] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2017_  (.CLK(clknet_5_16__leaf_clk),
    .D(\u_adc_decim/_0122_ ),
    .RESET_B(\u_adc_decim/net247 ),
    .Q(\u_adc_decim/int2[22] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2018_  (.CLK(clknet_5_16__leaf_clk),
    .D(\u_adc_decim/_0121_ ),
    .RESET_B(\u_adc_decim/net248 ),
    .Q(\u_adc_decim/int2[23] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2019_  (.CLK(clknet_5_17__leaf_clk),
    .D(\u_adc_decim/_0216_ ),
    .RESET_B(\u_adc_decim/net249 ),
    .Q(\u_adc_decim/int2[24] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2020_  (.CLK(clknet_5_5__leaf_clk),
    .D(\u_adc_decim/_0120_ ),
    .RESET_B(\u_adc_decim/net247 ),
    .Q(\u_adc_decim/diff1_d[0] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2021_  (.CLK(clknet_5_6__leaf_clk),
    .D(\u_adc_decim/_0119_ ),
    .RESET_B(\u_adc_decim/net248 ),
    .Q(\u_adc_decim/diff1_d[1] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2022_  (.CLK(clknet_5_6__leaf_clk),
    .D(\u_adc_decim/_0118_ ),
    .RESET_B(\u_adc_decim/net248 ),
    .Q(\u_adc_decim/diff1_d[2] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2023_  (.CLK(clknet_5_6__leaf_clk),
    .D(\u_adc_decim/_0117_ ),
    .RESET_B(\u_adc_decim/net248 ),
    .Q(\u_adc_decim/diff1_d[3] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2024_  (.CLK(clknet_5_9__leaf_clk),
    .D(\u_adc_decim/_0116_ ),
    .RESET_B(\u_adc_decim/net245 ),
    .Q(\u_adc_decim/diff1_d[4] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2025_  (.CLK(clknet_5_9__leaf_clk),
    .D(\u_adc_decim/_0115_ ),
    .RESET_B(\u_adc_decim/net245 ),
    .Q(\u_adc_decim/diff1_d[5] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2026_  (.CLK(clknet_5_9__leaf_clk),
    .D(\u_adc_decim/_0114_ ),
    .RESET_B(\u_adc_decim/net245 ),
    .Q(\u_adc_decim/diff1_d[6] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2027_  (.CLK(clknet_5_10__leaf_clk),
    .D(\u_adc_decim/_0113_ ),
    .RESET_B(\u_adc_decim/net246 ),
    .Q(\u_adc_decim/diff1_d[7] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2028_  (.CLK(clknet_5_10__leaf_clk),
    .D(\u_adc_decim/_0112_ ),
    .RESET_B(\u_adc_decim/net246 ),
    .Q(\u_adc_decim/diff1_d[8] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2029_  (.CLK(clknet_5_10__leaf_clk),
    .D(\u_adc_decim/_0111_ ),
    .RESET_B(\u_adc_decim/net246 ),
    .Q(\u_adc_decim/diff1_d[9] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2030_  (.CLK(clknet_5_8__leaf_clk),
    .D(\u_adc_decim/_0110_ ),
    .RESET_B(\u_adc_decim/net246 ),
    .Q(\u_adc_decim/diff1_d[10] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2031_  (.CLK(clknet_5_8__leaf_clk),
    .D(\u_adc_decim/_0109_ ),
    .RESET_B(\u_adc_decim/net246 ),
    .Q(\u_adc_decim/diff1_d[11] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2032_  (.CLK(clknet_5_8__leaf_clk),
    .D(\u_adc_decim/_0108_ ),
    .RESET_B(\u_adc_decim/net245 ),
    .Q(\u_adc_decim/diff1_d[12] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2033_  (.CLK(clknet_5_2__leaf_clk),
    .D(\u_adc_decim/_0107_ ),
    .RESET_B(\u_adc_decim/net245 ),
    .Q(\u_adc_decim/diff1_d[13] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2034_  (.CLK(clknet_5_1__leaf_clk),
    .D(\u_adc_decim/_0106_ ),
    .RESET_B(\u_adc_decim/net245 ),
    .Q(\u_adc_decim/diff1_d[14] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2035_  (.CLK(clknet_5_1__leaf_clk),
    .D(\u_adc_decim/_0105_ ),
    .RESET_B(\u_adc_decim/net245 ),
    .Q(\u_adc_decim/diff1_d[15] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2036_  (.CLK(clknet_5_4__leaf_clk),
    .D(\u_adc_decim/_0104_ ),
    .RESET_B(\u_adc_decim/net247 ),
    .Q(\u_adc_decim/diff1_d[16] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2037_  (.CLK(clknet_5_4__leaf_clk),
    .D(\u_adc_decim/_0103_ ),
    .RESET_B(\u_adc_decim/net247 ),
    .Q(\u_adc_decim/diff1_d[17] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2038_  (.CLK(clknet_5_5__leaf_clk),
    .D(\u_adc_decim/_0102_ ),
    .RESET_B(\u_adc_decim/net247 ),
    .Q(\u_adc_decim/diff1_d[18] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2039_  (.CLK(clknet_5_5__leaf_clk),
    .D(\u_adc_decim/_0101_ ),
    .RESET_B(\u_adc_decim/net247 ),
    .Q(\u_adc_decim/diff1_d[19] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2040_  (.CLK(clknet_5_7__leaf_clk),
    .D(\u_adc_decim/_0100_ ),
    .RESET_B(\u_adc_decim/net247 ),
    .Q(\u_adc_decim/diff1_d[20] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2041_  (.CLK(clknet_5_16__leaf_clk),
    .D(\u_adc_decim/_0099_ ),
    .RESET_B(\u_adc_decim/net247 ),
    .Q(\u_adc_decim/diff1_d[21] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2042_  (.CLK(clknet_5_16__leaf_clk),
    .D(\u_adc_decim/_0098_ ),
    .RESET_B(\u_adc_decim/net247 ),
    .Q(\u_adc_decim/diff1_d[22] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2043_  (.CLK(clknet_5_17__leaf_clk),
    .D(\u_adc_decim/_0097_ ),
    .RESET_B(\u_adc_decim/net248 ),
    .Q(\u_adc_decim/diff1_d[23] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2044_  (.CLK(clknet_5_17__leaf_clk),
    .D(\u_adc_decim/_0217_ ),
    .RESET_B(\u_adc_decim/net249 ),
    .Q(\u_adc_decim/diff1_d[24] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2045_  (.CLK(clknet_5_20__leaf_clk),
    .D(\u_adc_decim/_0096_ ),
    .RESET_B(net251),
    .Q(\u_adc_decim/comb2_r[0] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2046_  (.CLK(clknet_5_22__leaf_clk),
    .D(\u_adc_decim/_0095_ ),
    .RESET_B(net251),
    .Q(\u_adc_decim/comb2_r[1] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2047_  (.CLK(clknet_5_22__leaf_clk),
    .D(\u_adc_decim/_0094_ ),
    .RESET_B(net251),
    .Q(\u_adc_decim/comb2_r[2] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2048_  (.CLK(clknet_5_22__leaf_clk),
    .D(\u_adc_decim/_0093_ ),
    .RESET_B(net251),
    .Q(\u_adc_decim/comb2_r[3] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2049_  (.CLK(clknet_5_22__leaf_clk),
    .D(\u_adc_decim/_0092_ ),
    .RESET_B(\u_adc_decim/net249 ),
    .Q(\u_adc_decim/comb2_r[4] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2050_  (.CLK(clknet_5_25__leaf_clk),
    .D(\u_adc_decim/_0091_ ),
    .RESET_B(\u_adc_decim/net249 ),
    .Q(\u_adc_decim/comb2_r[5] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2051_  (.CLK(clknet_5_25__leaf_clk),
    .D(\u_adc_decim/_0090_ ),
    .RESET_B(\u_adc_decim/net249 ),
    .Q(\u_adc_decim/comb2_r[6] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2052_  (.CLK(clknet_5_13__leaf_clk),
    .D(\u_adc_decim/_0089_ ),
    .RESET_B(\u_adc_decim/net248 ),
    .Q(\u_adc_decim/comb2_r[7] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2053_  (.CLK(clknet_5_13__leaf_clk),
    .D(\u_adc_decim/_0088_ ),
    .RESET_B(\u_adc_decim/net246 ),
    .Q(\u_adc_decim/comb2_r[8] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2054_  (.CLK(clknet_5_14__leaf_clk),
    .D(\u_adc_decim/_0087_ ),
    .RESET_B(\u_adc_decim/net246 ),
    .Q(\u_adc_decim/comb2_r[9] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2055_  (.CLK(clknet_5_14__leaf_clk),
    .D(\u_adc_decim/_0086_ ),
    .RESET_B(\u_adc_decim/net246 ),
    .Q(\u_adc_decim/comb2_r[10] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2056_  (.CLK(clknet_5_14__leaf_clk),
    .D(\u_adc_decim/_0085_ ),
    .RESET_B(\u_adc_decim/net246 ),
    .Q(\u_adc_decim/comb2_r[11] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2057_  (.CLK(clknet_5_14__leaf_clk),
    .D(\u_adc_decim/_0084_ ),
    .RESET_B(\u_adc_decim/net246 ),
    .Q(\u_adc_decim/comb2_r[12] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2058_  (.CLK(clknet_5_14__leaf_clk),
    .D(\u_adc_decim/_0083_ ),
    .RESET_B(\u_adc_decim/net246 ),
    .Q(\u_adc_decim/comb2_r[13] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2059_  (.CLK(clknet_5_14__leaf_clk),
    .D(\u_adc_decim/_0082_ ),
    .RESET_B(\u_adc_decim/net246 ),
    .Q(\u_adc_decim/comb2_r[14] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2060_  (.CLK(clknet_5_13__leaf_clk),
    .D(\u_adc_decim/_0081_ ),
    .RESET_B(\u_adc_decim/net248 ),
    .Q(\u_adc_decim/comb2_r[15] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2061_  (.CLK(clknet_5_13__leaf_clk),
    .D(\u_adc_decim/_0080_ ),
    .RESET_B(\u_adc_decim/net248 ),
    .Q(\u_adc_decim/comb2_r[16] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2062_  (.CLK(clknet_5_13__leaf_clk),
    .D(\u_adc_decim/_0079_ ),
    .RESET_B(\u_adc_decim/net248 ),
    .Q(\u_adc_decim/comb2_r[17] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2063_  (.CLK(clknet_5_13__leaf_clk),
    .D(\u_adc_decim/_0078_ ),
    .RESET_B(\u_adc_decim/net248 ),
    .Q(\u_adc_decim/comb2_r[18] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2064_  (.CLK(clknet_5_24__leaf_clk),
    .D(\u_adc_decim/_0077_ ),
    .RESET_B(\u_adc_decim/net248 ),
    .Q(\u_adc_decim/comb2_r[19] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2065_  (.CLK(clknet_5_24__leaf_clk),
    .D(\u_adc_decim/_0076_ ),
    .RESET_B(\u_adc_decim/net248 ),
    .Q(\u_adc_decim/comb2_r[20] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2066_  (.CLK(clknet_5_24__leaf_clk),
    .D(\u_adc_decim/_0075_ ),
    .RESET_B(net251),
    .Q(\u_adc_decim/comb2_r[21] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2067_  (.CLK(clknet_5_25__leaf_clk),
    .D(\u_adc_decim/_0074_ ),
    .RESET_B(net251),
    .Q(\u_adc_decim/comb2_r[22] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2068_  (.CLK(clknet_5_24__leaf_clk),
    .D(\u_adc_decim/_0073_ ),
    .RESET_B(\u_adc_decim/net249 ),
    .Q(\u_adc_decim/comb2_r[23] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2069_  (.CLK(clknet_5_19__leaf_clk),
    .D(\u_adc_decim/_0218_ ),
    .RESET_B(\u_adc_decim/net249 ),
    .Q(\u_adc_decim/comb2_r[24] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2070_  (.CLK(clknet_5_7__leaf_clk),
    .D(\u_adc_decim/_0072_ ),
    .RESET_B(\u_adc_decim/net247 ),
    .Q(\u_adc_decim/int3[0] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2071_  (.CLK(clknet_5_7__leaf_clk),
    .D(\u_adc_decim/_0071_ ),
    .RESET_B(\u_adc_decim/net248 ),
    .Q(\u_adc_decim/int3[1] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2072_  (.CLK(clknet_5_6__leaf_clk),
    .D(\u_adc_decim/_0070_ ),
    .RESET_B(\u_adc_decim/net248 ),
    .Q(\u_adc_decim/int3[2] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2073_  (.CLK(clknet_5_6__leaf_clk),
    .D(\u_adc_decim/_0069_ ),
    .RESET_B(\u_adc_decim/net248 ),
    .Q(\u_adc_decim/int3[3] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2074_  (.CLK(clknet_5_6__leaf_clk),
    .D(\u_adc_decim/_0068_ ),
    .RESET_B(\u_adc_decim/net245 ),
    .Q(\u_adc_decim/int3[4] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2075_  (.CLK(clknet_5_9__leaf_clk),
    .D(\u_adc_decim/_0067_ ),
    .RESET_B(\u_adc_decim/net245 ),
    .Q(\u_adc_decim/int3[5] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2076_  (.CLK(clknet_5_9__leaf_clk),
    .D(\u_adc_decim/_0066_ ),
    .RESET_B(\u_adc_decim/net245 ),
    .Q(\u_adc_decim/int3[6] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2077_  (.CLK(clknet_5_10__leaf_clk),
    .D(\u_adc_decim/_0065_ ),
    .RESET_B(\u_adc_decim/net246 ),
    .Q(\u_adc_decim/int3[7] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2078_  (.CLK(clknet_5_10__leaf_clk),
    .D(\u_adc_decim/_0064_ ),
    .RESET_B(\u_adc_decim/net246 ),
    .Q(\u_adc_decim/int3[8] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2079_  (.CLK(clknet_5_10__leaf_clk),
    .D(\u_adc_decim/_0063_ ),
    .RESET_B(\u_adc_decim/net246 ),
    .Q(\u_adc_decim/int3[9] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2080_  (.CLK(clknet_5_8__leaf_clk),
    .D(\u_adc_decim/_0062_ ),
    .RESET_B(\u_adc_decim/net246 ),
    .Q(\u_adc_decim/int3[10] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2081_  (.CLK(clknet_5_8__leaf_clk),
    .D(\u_adc_decim/_0061_ ),
    .RESET_B(\u_adc_decim/net246 ),
    .Q(\u_adc_decim/int3[11] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2082_  (.CLK(clknet_5_2__leaf_clk),
    .D(\u_adc_decim/_0060_ ),
    .RESET_B(\u_adc_decim/net245 ),
    .Q(\u_adc_decim/int3[12] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2083_  (.CLK(clknet_5_0__leaf_clk),
    .D(\u_adc_decim/_0059_ ),
    .RESET_B(\u_adc_decim/net245 ),
    .Q(\u_adc_decim/int3[13] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2084_  (.CLK(clknet_5_1__leaf_clk),
    .D(\u_adc_decim/_0058_ ),
    .RESET_B(\u_adc_decim/net245 ),
    .Q(\u_adc_decim/int3[14] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2085_  (.CLK(clknet_5_1__leaf_clk),
    .D(\u_adc_decim/_0057_ ),
    .RESET_B(\u_adc_decim/net245 ),
    .Q(\u_adc_decim/int3[15] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2086_  (.CLK(clknet_5_4__leaf_clk),
    .D(\u_adc_decim/_0056_ ),
    .RESET_B(\u_adc_decim/net247 ),
    .Q(\u_adc_decim/int3[16] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2087_  (.CLK(clknet_5_4__leaf_clk),
    .D(\u_adc_decim/_0055_ ),
    .RESET_B(\u_adc_decim/net247 ),
    .Q(\u_adc_decim/int3[17] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2088_  (.CLK(clknet_5_5__leaf_clk),
    .D(\u_adc_decim/_0054_ ),
    .RESET_B(\u_adc_decim/net247 ),
    .Q(\u_adc_decim/int3[18] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2089_  (.CLK(clknet_5_5__leaf_clk),
    .D(\u_adc_decim/_0053_ ),
    .RESET_B(\u_adc_decim/net247 ),
    .Q(\u_adc_decim/int3[19] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2090_  (.CLK(clknet_5_5__leaf_clk),
    .D(\u_adc_decim/_0052_ ),
    .RESET_B(\u_adc_decim/net247 ),
    .Q(\u_adc_decim/int3[20] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2091_  (.CLK(clknet_5_16__leaf_clk),
    .D(\u_adc_decim/_0051_ ),
    .RESET_B(\u_adc_decim/net247 ),
    .Q(\u_adc_decim/int3[21] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2092_  (.CLK(clknet_5_16__leaf_clk),
    .D(\u_adc_decim/_0050_ ),
    .RESET_B(\u_adc_decim/net247 ),
    .Q(\u_adc_decim/int3[22] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2093_  (.CLK(clknet_5_16__leaf_clk),
    .D(\u_adc_decim/_0049_ ),
    .RESET_B(\u_adc_decim/net248 ),
    .Q(\u_adc_decim/int3[23] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2094_  (.CLK(clknet_5_17__leaf_clk),
    .D(\u_adc_decim/_0219_ ),
    .RESET_B(\u_adc_decim/net249 ),
    .Q(\u_adc_decim/int3[24] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2095_  (.CLK(clknet_5_17__leaf_clk),
    .D(\u_adc_decim/_0048_ ),
    .RESET_B(\u_adc_decim/net249 ),
    .Q(\u_adc_decim/diff2_d[0] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2096_  (.CLK(clknet_5_17__leaf_clk),
    .D(\u_adc_decim/_0047_ ),
    .RESET_B(\u_adc_decim/net249 ),
    .Q(\u_adc_decim/diff2_d[1] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2097_  (.CLK(clknet_5_22__leaf_clk),
    .D(\u_adc_decim/_0046_ ),
    .RESET_B(\u_adc_decim/net249 ),
    .Q(\u_adc_decim/diff2_d[2] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2098_  (.CLK(clknet_5_19__leaf_clk),
    .D(\u_adc_decim/_0045_ ),
    .RESET_B(\u_adc_decim/net249 ),
    .Q(\u_adc_decim/diff2_d[3] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2099_  (.CLK(clknet_5_18__leaf_clk),
    .D(\u_adc_decim/_0044_ ),
    .RESET_B(\u_adc_decim/net248 ),
    .Q(\u_adc_decim/diff2_d[4] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2100_  (.CLK(clknet_5_24__leaf_clk),
    .D(\u_adc_decim/_0043_ ),
    .RESET_B(\u_adc_decim/net248 ),
    .Q(\u_adc_decim/diff2_d[5] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2101_  (.CLK(clknet_5_12__leaf_clk),
    .D(\u_adc_decim/_0042_ ),
    .RESET_B(\u_adc_decim/net248 ),
    .Q(\u_adc_decim/diff2_d[6] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2102_  (.CLK(clknet_5_14__leaf_clk),
    .D(\u_adc_decim/_0041_ ),
    .RESET_B(\u_adc_decim/net245 ),
    .Q(\u_adc_decim/diff2_d[7] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2103_  (.CLK(clknet_5_11__leaf_clk),
    .D(\u_adc_decim/_0040_ ),
    .RESET_B(\u_adc_decim/net246 ),
    .Q(\u_adc_decim/diff2_d[8] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2104_  (.CLK(clknet_5_11__leaf_clk),
    .D(\u_adc_decim/_0039_ ),
    .RESET_B(\u_adc_decim/net246 ),
    .Q(\u_adc_decim/diff2_d[9] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2105_  (.CLK(clknet_5_11__leaf_clk),
    .D(\u_adc_decim/_0038_ ),
    .RESET_B(\u_adc_decim/net246 ),
    .Q(\u_adc_decim/diff2_d[10] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2106_  (.CLK(clknet_5_10__leaf_clk),
    .D(\u_adc_decim/_0037_ ),
    .RESET_B(\u_adc_decim/net246 ),
    .Q(\u_adc_decim/diff2_d[11] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2107_  (.CLK(clknet_5_11__leaf_clk),
    .D(\u_adc_decim/_0036_ ),
    .RESET_B(\u_adc_decim/net246 ),
    .Q(\u_adc_decim/diff2_d[12] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2108_  (.CLK(clknet_5_9__leaf_clk),
    .D(\u_adc_decim/_0035_ ),
    .RESET_B(\u_adc_decim/net245 ),
    .Q(\u_adc_decim/diff2_d[13] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2109_  (.CLK(clknet_5_12__leaf_clk),
    .D(\u_adc_decim/_0034_ ),
    .RESET_B(\u_adc_decim/net245 ),
    .Q(\u_adc_decim/diff2_d[14] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2110_  (.CLK(clknet_5_12__leaf_clk),
    .D(\u_adc_decim/_0033_ ),
    .RESET_B(\u_adc_decim/net248 ),
    .Q(\u_adc_decim/diff2_d[15] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2111_  (.CLK(clknet_5_12__leaf_clk),
    .D(\u_adc_decim/_0032_ ),
    .RESET_B(\u_adc_decim/net248 ),
    .Q(\u_adc_decim/diff2_d[16] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2112_  (.CLK(clknet_5_7__leaf_clk),
    .D(\u_adc_decim/_0031_ ),
    .RESET_B(\u_adc_decim/net248 ),
    .Q(\u_adc_decim/diff2_d[17] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2113_  (.CLK(clknet_5_7__leaf_clk),
    .D(\u_adc_decim/_0030_ ),
    .RESET_B(\u_adc_decim/net248 ),
    .Q(\u_adc_decim/diff2_d[18] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2114_  (.CLK(clknet_5_18__leaf_clk),
    .D(\u_adc_decim/_0029_ ),
    .RESET_B(\u_adc_decim/net247 ),
    .Q(\u_adc_decim/diff2_d[19] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2115_  (.CLK(clknet_5_18__leaf_clk),
    .D(\u_adc_decim/_0028_ ),
    .RESET_B(\u_adc_decim/net248 ),
    .Q(\u_adc_decim/diff2_d[20] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2116_  (.CLK(clknet_5_18__leaf_clk),
    .D(\u_adc_decim/_0027_ ),
    .RESET_B(\u_adc_decim/net248 ),
    .Q(\u_adc_decim/diff2_d[21] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2117_  (.CLK(clknet_5_19__leaf_clk),
    .D(\u_adc_decim/_0026_ ),
    .RESET_B(\u_adc_decim/net248 ),
    .Q(\u_adc_decim/diff2_d[22] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2118_  (.CLK(clknet_5_19__leaf_clk),
    .D(\u_adc_decim/_0025_ ),
    .RESET_B(\u_adc_decim/net249 ),
    .Q(\u_adc_decim/diff2_d[23] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2119_  (.CLK(clknet_5_19__leaf_clk),
    .D(\u_adc_decim/_0220_ ),
    .RESET_B(\u_adc_decim/net249 ),
    .Q(\u_adc_decim/diff2_d[24] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2120_  (.CLK(clknet_5_6__leaf_clk),
    .D(\u_adc_decim/_0024_ ),
    .RESET_B(\u_adc_decim/net245 ),
    .Q(\u_adc_decim/int1[0] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2121_  (.CLK(clknet_5_3__leaf_clk),
    .D(\u_adc_decim/_0023_ ),
    .RESET_B(\u_adc_decim/net245 ),
    .Q(\u_adc_decim/int1[1] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2122_  (.CLK(clknet_5_3__leaf_clk),
    .D(\u_adc_decim/_0022_ ),
    .RESET_B(\u_adc_decim/net245 ),
    .Q(\u_adc_decim/int1[2] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2123_  (.CLK(clknet_5_3__leaf_clk),
    .D(\u_adc_decim/_0021_ ),
    .RESET_B(\u_adc_decim/net245 ),
    .Q(\u_adc_decim/int1[3] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2124_  (.CLK(clknet_5_2__leaf_clk),
    .D(\u_adc_decim/_0020_ ),
    .RESET_B(\u_adc_decim/net245 ),
    .Q(\u_adc_decim/int1[4] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2125_  (.CLK(clknet_5_2__leaf_clk),
    .D(\u_adc_decim/_0019_ ),
    .RESET_B(\u_adc_decim/net245 ),
    .Q(\u_adc_decim/int1[5] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2126_  (.CLK(clknet_5_2__leaf_clk),
    .D(\u_adc_decim/_0018_ ),
    .RESET_B(\u_adc_decim/net245 ),
    .Q(\u_adc_decim/int1[6] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2127_  (.CLK(clknet_5_2__leaf_clk),
    .D(\u_adc_decim/_0017_ ),
    .RESET_B(\u_adc_decim/net245 ),
    .Q(\u_adc_decim/int1[7] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2128_  (.CLK(clknet_5_2__leaf_clk),
    .D(\u_adc_decim/_0016_ ),
    .RESET_B(\u_adc_decim/net245 ),
    .Q(\u_adc_decim/int1[8] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2129_  (.CLK(clknet_5_2__leaf_clk),
    .D(\u_adc_decim/_0015_ ),
    .RESET_B(\u_adc_decim/net245 ),
    .Q(\u_adc_decim/int1[9] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2130_  (.CLK(clknet_5_8__leaf_clk),
    .D(\u_adc_decim/_0014_ ),
    .RESET_B(\u_adc_decim/net245 ),
    .Q(\u_adc_decim/int1[10] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2131_  (.CLK(clknet_5_2__leaf_clk),
    .D(\u_adc_decim/_0013_ ),
    .RESET_B(\u_adc_decim/net245 ),
    .Q(\u_adc_decim/int1[11] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2132_  (.CLK(clknet_5_2__leaf_clk),
    .D(\u_adc_decim/_0012_ ),
    .RESET_B(\u_adc_decim/net245 ),
    .Q(\u_adc_decim/int1[12] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2133_  (.CLK(clknet_5_0__leaf_clk),
    .D(\u_adc_decim/_0011_ ),
    .RESET_B(\u_adc_decim/net245 ),
    .Q(\u_adc_decim/int1[13] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2134_  (.CLK(clknet_5_0__leaf_clk),
    .D(\u_adc_decim/_0010_ ),
    .RESET_B(\u_adc_decim/net245 ),
    .Q(\u_adc_decim/int1[14] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2135_  (.CLK(clknet_5_0__leaf_clk),
    .D(\u_adc_decim/_0009_ ),
    .RESET_B(\u_adc_decim/net245 ),
    .Q(\u_adc_decim/int1[15] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2136_  (.CLK(clknet_5_0__leaf_clk),
    .D(\u_adc_decim/_0008_ ),
    .RESET_B(\u_adc_decim/net245 ),
    .Q(\u_adc_decim/int1[16] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2137_  (.CLK(clknet_5_0__leaf_clk),
    .D(\u_adc_decim/_0007_ ),
    .RESET_B(\u_adc_decim/net245 ),
    .Q(\u_adc_decim/int1[17] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2138_  (.CLK(clknet_5_0__leaf_clk),
    .D(\u_adc_decim/_0006_ ),
    .RESET_B(\u_adc_decim/net245 ),
    .Q(\u_adc_decim/int1[18] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2139_  (.CLK(clknet_5_4__leaf_clk),
    .D(\u_adc_decim/_0005_ ),
    .RESET_B(\u_adc_decim/net247 ),
    .Q(\u_adc_decim/int1[19] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2140_  (.CLK(clknet_5_5__leaf_clk),
    .D(\u_adc_decim/_0004_ ),
    .RESET_B(\u_adc_decim/net247 ),
    .Q(\u_adc_decim/int1[20] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2141_  (.CLK(clknet_5_16__leaf_clk),
    .D(\u_adc_decim/_0003_ ),
    .RESET_B(\u_adc_decim/net247 ),
    .Q(\u_adc_decim/int1[21] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2142_  (.CLK(clknet_5_16__leaf_clk),
    .D(\u_adc_decim/_0002_ ),
    .RESET_B(\u_adc_decim/net247 ),
    .Q(\u_adc_decim/int1[22] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2143_  (.CLK(clknet_5_16__leaf_clk),
    .D(\u_adc_decim/_0001_ ),
    .RESET_B(\u_adc_decim/net248 ),
    .Q(\u_adc_decim/int1[23] ));
 sky130_fd_sc_hd__dfrtp_1 \u_adc_decim/_2144_  (.CLK(clknet_5_17__leaf_clk),
    .D(\u_adc_decim/_0221_ ),
    .RESET_B(\u_adc_decim/net249 ),
    .Q(\u_adc_decim/int1[24] ));
 sky130_fd_sc_hd__clkdlybuf4s50_1 \u_adc_decim/fanout13  (.A(adc_en),
    .X(\u_adc_decim/net13 ));
 sky130_fd_sc_hd__clkdlybuf4s50_1 \u_adc_decim/fanout14  (.A(adc_en),
    .X(\u_adc_decim/net14 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place134  (.A(\u_adc_decim/net254 ),
    .X(\u_adc_decim/net134 ));
 sky130_fd_sc_hd__buf_6 \u_adc_decim/place135  (.A(\u_adc_decim/_0584_ ),
    .X(\u_adc_decim/net135 ));
 sky130_fd_sc_hd__buf_6 \u_adc_decim/place136  (.A(\u_adc_decim/_0790_ ),
    .X(\u_adc_decim/net136 ));
 sky130_fd_sc_hd__buf_6 \u_adc_decim/place137  (.A(\u_adc_decim/net279 ),
    .X(\u_adc_decim/net137 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place138  (.A(\u_adc_decim/net271 ),
    .X(\u_adc_decim/net138 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place139  (.A(\u_adc_decim/_0637_ ),
    .X(\u_adc_decim/net139 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place140  (.A(\u_adc_decim/_0580_ ),
    .X(\u_adc_decim/net140 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place141  (.A(\u_adc_decim/_0636_ ),
    .X(\u_adc_decim/net141 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place142  (.A(\u_adc_decim/_0787_ ),
    .X(\u_adc_decim/net142 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place143  (.A(\u_adc_decim/_0635_ ),
    .X(\u_adc_decim/net143 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place144  (.A(\u_adc_decim/_0578_ ),
    .X(\u_adc_decim/net144 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place145  (.A(\u_adc_decim/_0786_ ),
    .X(\u_adc_decim/net145 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place146  (.A(\u_adc_decim/_0634_ ),
    .X(\u_adc_decim/net146 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place147  (.A(\u_adc_decim/_0577_ ),
    .X(\u_adc_decim/net147 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place148  (.A(\u_adc_decim/_0785_ ),
    .X(\u_adc_decim/net148 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place149  (.A(\u_adc_decim/_0633_ ),
    .X(\u_adc_decim/net149 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place150  (.A(\u_adc_decim/_0576_ ),
    .X(\u_adc_decim/net150 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place151  (.A(\u_adc_decim/_0784_ ),
    .X(\u_adc_decim/net151 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place152  (.A(\u_adc_decim/_0783_ ),
    .X(\u_adc_decim/net152 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place153  (.A(\u_adc_decim/_0573_ ),
    .X(\u_adc_decim/net153 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place154  (.A(\u_adc_decim/_0857_ ),
    .X(\u_adc_decim/net154 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place155  (.A(\u_adc_decim/_0782_ ),
    .X(\u_adc_decim/net155 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place156  (.A(\u_adc_decim/_0725_ ),
    .X(\u_adc_decim/net156 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place157  (.A(\u_adc_decim/_0630_ ),
    .X(\u_adc_decim/net157 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place158  (.A(\u_adc_decim/_0856_ ),
    .X(\u_adc_decim/net158 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place159  (.A(\u_adc_decim/_0781_ ),
    .X(\u_adc_decim/net159 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place160  (.A(\u_adc_decim/_0629_ ),
    .X(\u_adc_decim/net160 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place161  (.A(\u_adc_decim/_0571_ ),
    .X(\u_adc_decim/net161 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place162  (.A(\u_adc_decim/_0780_ ),
    .X(\u_adc_decim/net162 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place163  (.A(\u_adc_decim/_0723_ ),
    .X(\u_adc_decim/net163 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place164  (.A(\u_adc_decim/_0628_ ),
    .X(\u_adc_decim/net164 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place165  (.A(\u_adc_decim/_0570_ ),
    .X(\u_adc_decim/net165 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place166  (.A(\u_adc_decim/_0779_ ),
    .X(\u_adc_decim/net166 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place167  (.A(\u_adc_decim/_0627_ ),
    .X(\u_adc_decim/net167 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place168  (.A(\u_adc_decim/_0569_ ),
    .X(\u_adc_decim/net168 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place169  (.A(\u_adc_decim/_0778_ ),
    .X(\u_adc_decim/net169 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place170  (.A(\u_adc_decim/_0626_ ),
    .X(\u_adc_decim/net170 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place171  (.A(\u_adc_decim/_0568_ ),
    .X(\u_adc_decim/net171 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place172  (.A(\u_adc_decim/_0777_ ),
    .X(\u_adc_decim/net172 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place173  (.A(\u_adc_decim/_0625_ ),
    .X(\u_adc_decim/net173 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place174  (.A(\u_adc_decim/_0567_ ),
    .X(\u_adc_decim/net174 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place175  (.A(\u_adc_decim/_0846_ ),
    .X(\u_adc_decim/net175 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place176  (.A(\u_adc_decim/net270 ),
    .X(\u_adc_decim/net176 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place177  (.A(\u_adc_decim/_0624_ ),
    .X(\u_adc_decim/net177 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place178  (.A(\u_adc_decim/_0566_ ),
    .X(\u_adc_decim/net178 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place179  (.A(\u_adc_decim/_0845_ ),
    .X(\u_adc_decim/net179 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place180  (.A(\u_adc_decim/_0716_ ),
    .X(\u_adc_decim/net180 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place181  (.A(\u_adc_decim/_0623_ ),
    .X(\u_adc_decim/net181 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place182  (.A(\u_adc_decim/_0565_ ),
    .X(\u_adc_decim/net182 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place183  (.A(\u_adc_decim/_0844_ ),
    .X(\u_adc_decim/net183 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place184  (.A(\u_adc_decim/_0564_ ),
    .X(\u_adc_decim/net184 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place185  (.A(\u_adc_decim/_0842_ ),
    .X(\u_adc_decim/net185 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place186  (.A(\u_adc_decim/_0563_ ),
    .X(\u_adc_decim/net186 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place187  (.A(\u_adc_decim/_0840_ ),
    .X(\u_adc_decim/net187 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place188  (.A(\u_adc_decim/_0836_ ),
    .X(\u_adc_decim/net188 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place189  (.A(\u_adc_decim/_0617_ ),
    .X(\u_adc_decim/net189 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place190  (.A(\u_adc_decim/net191 ),
    .X(\u_adc_decim/net190 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place191  (.A(\u_adc_decim/_0592_ ),
    .X(\u_adc_decim/net191 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place192  (.A(\u_adc_decim/_0767_ ),
    .X(\u_adc_decim/net192 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place193  (.A(\u_adc_decim/_0616_ ),
    .X(\u_adc_decim/net193 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place194  (.A(\u_adc_decim/_0832_ ),
    .X(\u_adc_decim/net194 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place195  (.A(\u_adc_decim/_0765_ ),
    .X(\u_adc_decim/net195 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place196  (.A(\u_adc_decim/_0761_ ),
    .X(\u_adc_decim/net196 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place197  (.A(\u_adc_decim/_0829_ ),
    .X(\u_adc_decim/net197 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place198  (.A(\u_adc_decim/_0828_ ),
    .X(\u_adc_decim/net198 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place199  (.A(\u_adc_decim/_0484_ ),
    .X(\u_adc_decim/net199 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place200  (.A(\u_adc_decim/_0703_ ),
    .X(\u_adc_decim/net200 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place201  (.A(\u_adc_decim/_0503_ ),
    .X(\u_adc_decim/net201 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place202  (.A(\u_adc_decim/_0612_ ),
    .X(\u_adc_decim/net202 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place203  (.A(\u_adc_decim/_0611_ ),
    .X(\u_adc_decim/net203 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place204  (.A(\u_adc_decim/_0607_ ),
    .X(\u_adc_decim/net204 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place205  (.A(\u_adc_decim/_0604_ ),
    .X(\u_adc_decim/net205 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place206  (.A(\u_adc_decim/_0481_ ),
    .X(\u_adc_decim/net206 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place207  (.A(\u_adc_decim/int1[2] ),
    .X(\u_adc_decim/net207 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place208  (.A(\u_adc_decim/net209 ),
    .X(\u_adc_decim/net208 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place209  (.A(\u_adc_decim/int1[1] ),
    .X(\u_adc_decim/net209 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place210  (.A(\u_adc_decim/int1[0] ),
    .X(\u_adc_decim/net210 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place211  (.A(\u_adc_decim/diff2_d[2] ),
    .X(\u_adc_decim/net211 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place212  (.A(\u_adc_decim/diff2_d[1] ),
    .X(\u_adc_decim/net212 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place213  (.A(\u_adc_decim/diff2_d[0] ),
    .X(\u_adc_decim/net213 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place214  (.A(\u_adc_decim/int3[10] ),
    .X(\u_adc_decim/net214 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place215  (.A(\u_adc_decim/int3[9] ),
    .X(\u_adc_decim/net215 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place216  (.A(\u_adc_decim/int3[8] ),
    .X(\u_adc_decim/net216 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place217  (.A(\u_adc_decim/int3[7] ),
    .X(\u_adc_decim/net217 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place218  (.A(\u_adc_decim/int3[6] ),
    .X(\u_adc_decim/net218 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place219  (.A(\u_adc_decim/int3[5] ),
    .X(\u_adc_decim/net219 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place220  (.A(\u_adc_decim/int3[4] ),
    .X(\u_adc_decim/net220 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place221  (.A(\u_adc_decim/int3[3] ),
    .X(\u_adc_decim/net221 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place222  (.A(\u_adc_decim/net223 ),
    .X(\u_adc_decim/net222 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place223  (.A(\u_adc_decim/int3[2] ),
    .X(\u_adc_decim/net223 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place224  (.A(\u_adc_decim/int3[1] ),
    .X(\u_adc_decim/net224 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place225  (.A(\u_adc_decim/int3[0] ),
    .X(\u_adc_decim/net225 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place226  (.A(\u_adc_decim/comb2_r[8] ),
    .X(\u_adc_decim/net226 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place227  (.A(\u_adc_decim/comb2_r[7] ),
    .X(\u_adc_decim/net227 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place228  (.A(\u_adc_decim/comb2_r[3] ),
    .X(\u_adc_decim/net228 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place229  (.A(\u_adc_decim/comb2_r[2] ),
    .X(\u_adc_decim/net229 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place230  (.A(\u_adc_decim/comb2_r[1] ),
    .X(\u_adc_decim/net230 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place231  (.A(\u_adc_decim/comb2_r[0] ),
    .X(\u_adc_decim/net231 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place232  (.A(\u_adc_decim/diff1_d[1] ),
    .X(\u_adc_decim/net232 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place233  (.A(\u_adc_decim/diff1_d[0] ),
    .X(\u_adc_decim/net233 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place234  (.A(\u_adc_decim/int2[2] ),
    .X(\u_adc_decim/net234 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place235  (.A(\u_adc_decim/int2[1] ),
    .X(\u_adc_decim/net235 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place236  (.A(\u_adc_decim/int2[0] ),
    .X(\u_adc_decim/net236 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place237  (.A(\u_adc_decim/comb1_r[3] ),
    .X(\u_adc_decim/net237 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place238  (.A(\u_adc_decim/comb1_r[2] ),
    .X(\u_adc_decim/net238 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place239  (.A(\u_adc_decim/comb1_r[1] ),
    .X(\u_adc_decim/net239 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place240  (.A(\u_adc_decim/comb1_r[0] ),
    .X(\u_adc_decim/net240 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place241  (.A(\u_adc_decim/diff3_d[6] ),
    .X(\u_adc_decim/net241 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place242  (.A(\u_adc_decim/diff3_d[4] ),
    .X(\u_adc_decim/net242 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place243  (.A(\u_adc_decim/strobe_d2 ),
    .X(\u_adc_decim/net243 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place244  (.A(\u_adc_decim/strobe_d1 ),
    .X(\u_adc_decim/net244 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place245  (.A(\u_adc_decim/net246 ),
    .X(\u_adc_decim/net245 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place246  (.A(net10),
    .X(\u_adc_decim/net246 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place247  (.A(\u_adc_decim/net248 ),
    .X(\u_adc_decim/net247 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place248  (.A(net251),
    .X(\u_adc_decim/net248 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/place249  (.A(net251),
    .X(\u_adc_decim/net249 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/rebuffer253  (.A(\u_adc_decim/_0581_ ),
    .X(\u_adc_decim/net253 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/rebuffer254  (.A(\u_adc_decim/_0639_ ),
    .X(\u_adc_decim/net254 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/rebuffer262  (.A(\u_adc_decim/_0575_ ),
    .X(\u_adc_decim/net262 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/rebuffer263  (.A(\u_adc_decim/_0775_ ),
    .X(\u_adc_decim/net263 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/rebuffer264  (.A(\u_adc_decim/_0774_ ),
    .X(\u_adc_decim/net264 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/rebuffer265  (.A(\u_adc_decim/_0773_ ),
    .X(\u_adc_decim/net265 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/rebuffer269  (.A(\u_adc_decim/_0769_ ),
    .X(\u_adc_decim/net269 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/rebuffer270  (.A(\u_adc_decim/_0776_ ),
    .X(\u_adc_decim/net270 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/rebuffer271  (.A(\u_adc_decim/_0789_ ),
    .X(\u_adc_decim/net271 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/rebuffer272  (.A(\u_adc_decim/int2[1] ),
    .X(\u_adc_decim/net272 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/rebuffer273  (.A(\u_adc_decim/_0838_ ),
    .X(\u_adc_decim/net273 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/rebuffer274  (.A(\u_adc_decim/_0833_ ),
    .X(\u_adc_decim/net274 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/rebuffer275  (.A(\u_adc_decim/_0834_ ),
    .X(\u_adc_decim/net275 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/rebuffer276  (.A(\u_adc_decim/_0620_ ),
    .X(\u_adc_decim/net276 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/rebuffer277  (.A(\u_adc_decim/_0622_ ),
    .X(\u_adc_decim/net277 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/rebuffer278  (.A(\u_adc_decim/_0619_ ),
    .X(\u_adc_decim/net278 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/rebuffer279  (.A(\u_adc_decim/_0638_ ),
    .X(\u_adc_decim/net279 ));
 sky130_fd_sc_hd__buf_4 \u_adc_decim/rebuffer284  (.A(\u_adc_decim/_0579_ ),
    .X(\u_adc_decim/net284 ));
 sky130_fd_sc_hd__clkinv_1 \u_dac_dsm/_366_  (.A(\u_dac_dsm/x_in_r[16] ),
    .Y(\u_dac_dsm/_058_ ));
 sky130_fd_sc_hd__clkinv_1 \u_dac_dsm/_367_  (.A(\u_dac_dsm/e2[1] ),
    .Y(\u_dac_dsm/_059_ ));
 sky130_fd_sc_hd__clkinv_1 \u_dac_dsm/_368_  (.A(\u_dac_dsm/x_in_r[15] ),
    .Y(\u_dac_dsm/_068_ ));
 sky130_fd_sc_hd__a21bo_1 \u_dac_dsm/_369_  (.A1(\u_dac_dsm/x_in_r[5] ),
    .A2(\u_dac_dsm/_149_ ),
    .B1_N(\u_dac_dsm/_156_ ),
    .X(\u_dac_dsm/_157_ ));
 sky130_fd_sc_hd__and2_0 \u_dac_dsm/_370_  (.A(\u_dac_dsm/_155_ ),
    .B(\u_dac_dsm/_157_ ),
    .X(\u_dac_dsm/_158_ ));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 \u_dac_dsm/_371_  (.A(\u_dac_dsm/e1[2] ),
    .SLEEP(\u_dac_dsm/e2[3] ),
    .X(\u_dac_dsm/_159_ ));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 \u_dac_dsm/_372_  (.A(\u_dac_dsm/e2[3] ),
    .SLEEP(\u_dac_dsm/e1[2] ),
    .X(\u_dac_dsm/_160_ ));
 sky130_fd_sc_hd__o21bai_1 \u_dac_dsm/_373_  (.A1(\u_dac_dsm/x_in_r[3] ),
    .A2(\u_dac_dsm/_159_ ),
    .B1_N(\u_dac_dsm/_160_ ),
    .Y(\u_dac_dsm/_161_ ));
 sky130_fd_sc_hd__xnor2_1 \u_dac_dsm/_374_  (.A(\u_dac_dsm/e2[4] ),
    .B(\u_dac_dsm/e1[3] ),
    .Y(\u_dac_dsm/_162_ ));
 sky130_fd_sc_hd__xnor2_1 \u_dac_dsm/_375_  (.A(\u_dac_dsm/x_in_r[4] ),
    .B(\u_dac_dsm/_162_ ),
    .Y(\u_dac_dsm/_163_ ));
 sky130_fd_sc_hd__xnor2_1 \u_dac_dsm/_376_  (.A(\u_dac_dsm/_161_ ),
    .B(\u_dac_dsm/_163_ ),
    .Y(\u_dac_dsm/_164_ ));
 sky130_fd_sc_hd__nand2b_1 \u_dac_dsm/_377_  (.A_N(\u_dac_dsm/e2[2] ),
    .B(\u_dac_dsm/e1[1] ),
    .Y(\u_dac_dsm/_165_ ));
 sky130_fd_sc_hd__nand2b_1 \u_dac_dsm/_378_  (.A_N(\u_dac_dsm/e1[1] ),
    .B(\u_dac_dsm/e2[2] ),
    .Y(\u_dac_dsm/_166_ ));
 sky130_fd_sc_hd__clkinv_1 \u_dac_dsm/_379_  (.A(\u_dac_dsm/e1[16] ),
    .Y(\u_dac_dsm/_069_ ));
 sky130_fd_sc_hd__nand2_1 \u_dac_dsm/_380_  (.A(\u_dac_dsm/x_in_r[2] ),
    .B(\u_dac_dsm/_166_ ),
    .Y(\u_dac_dsm/_167_ ));
 sky130_fd_sc_hd__nand2_1 \u_dac_dsm/_381_  (.A(\u_dac_dsm/_165_ ),
    .B(\u_dac_dsm/_167_ ),
    .Y(\u_dac_dsm/_168_ ));
 sky130_fd_sc_hd__nor2_1 \u_dac_dsm/_382_  (.A(\u_dac_dsm/_159_ ),
    .B(\u_dac_dsm/_160_ ),
    .Y(\u_dac_dsm/_169_ ));
 sky130_fd_sc_hd__xor2_1 \u_dac_dsm/_383_  (.A(\u_dac_dsm/x_in_r[3] ),
    .B(\u_dac_dsm/_169_ ),
    .X(\u_dac_dsm/_170_ ));
 sky130_fd_sc_hd__nand2_1 \u_dac_dsm/_384_  (.A(\u_dac_dsm/_168_ ),
    .B(\u_dac_dsm/_170_ ),
    .Y(\u_dac_dsm/_171_ ));
 sky130_fd_sc_hd__nor2_1 \u_dac_dsm/_385_  (.A(\u_dac_dsm/_168_ ),
    .B(\u_dac_dsm/_170_ ),
    .Y(\u_dac_dsm/_172_ ));
 sky130_fd_sc_hd__nor2_1 \u_dac_dsm/_386_  (.A(\u_dac_dsm/x_in_r[2] ),
    .B(\u_dac_dsm/_166_ ),
    .Y(\u_dac_dsm/_173_ ));
 sky130_fd_sc_hd__o22ai_1 \u_dac_dsm/_387_  (.A1(\u_dac_dsm/_063_ ),
    .A2(\u_dac_dsm/_165_ ),
    .B1(\u_dac_dsm/_168_ ),
    .B2(\u_dac_dsm/_173_ ),
    .Y(\u_dac_dsm/_174_ ));
 sky130_fd_sc_hd__maj3_1 \u_dac_dsm/_388_  (.A(\u_dac_dsm/_059_ ),
    .B(\u_dac_dsm/x_in_r[1] ),
    .C(\u_dac_dsm/e1[0] ),
    .X(\u_dac_dsm/_175_ ));
 sky130_fd_sc_hd__xor2_1 \u_dac_dsm/_389_  (.A(\u_dac_dsm/_174_ ),
    .B(\u_dac_dsm/_175_ ),
    .X(\u_dac_dsm/_176_ ));
 sky130_fd_sc_hd__clkinv_1 \u_dac_dsm/_390_  (.A(dac_data[15]),
    .Y(\u_dac_dsm/_070_ ));
 sky130_fd_sc_hd__xor2_1 \u_dac_dsm/_391_  (.A(\u_dac_dsm/e2[1] ),
    .B(\u_dac_dsm/e1[0] ),
    .X(\u_dac_dsm/_177_ ));
 sky130_fd_sc_hd__xnor2_1 \u_dac_dsm/_392_  (.A(\u_dac_dsm/x_in_r[1] ),
    .B(\u_dac_dsm/_177_ ),
    .Y(\u_dac_dsm/_178_ ));
 sky130_fd_sc_hd__nand2b_1 \u_dac_dsm/_393_  (.A_N(\u_dac_dsm/x_in_r[0] ),
    .B(\u_dac_dsm/e2[0] ),
    .Y(\u_dac_dsm/_179_ ));
 sky130_fd_sc_hd__nand2_1 \u_dac_dsm/_394_  (.A(\u_dac_dsm/_178_ ),
    .B(\u_dac_dsm/_179_ ),
    .Y(\u_dac_dsm/_180_ ));
 sky130_fd_sc_hd__a32oi_1 \u_dac_dsm/_395_  (.A1(\u_dac_dsm/_176_ ),
    .A2(\u_dac_dsm/_178_ ),
    .A3(\u_dac_dsm/_179_ ),
    .B1(\u_dac_dsm/_175_ ),
    .B2(\u_dac_dsm/_174_ ),
    .Y(\u_dac_dsm/_181_ ));
 sky130_fd_sc_hd__a21oi_1 \u_dac_dsm/_396_  (.A1(\u_dac_dsm/_171_ ),
    .A2(\u_dac_dsm/_181_ ),
    .B1(\u_dac_dsm/_172_ ),
    .Y(\u_dac_dsm/_182_ ));
 sky130_fd_sc_hd__nand2b_1 \u_dac_dsm/_397_  (.A_N(\u_dac_dsm/_164_ ),
    .B(\u_dac_dsm/_182_ ),
    .Y(\u_dac_dsm/_183_ ));
 sky130_fd_sc_hd__o21ai_0 \u_dac_dsm/_398_  (.A1(\u_dac_dsm/_161_ ),
    .A2(\u_dac_dsm/_163_ ),
    .B1(\u_dac_dsm/_183_ ),
    .Y(\u_dac_dsm/_184_ ));
 sky130_fd_sc_hd__nor2_1 \u_dac_dsm/_399_  (.A(\u_dac_dsm/_155_ ),
    .B(\u_dac_dsm/_157_ ),
    .Y(\u_dac_dsm/_185_ ));
 sky130_fd_sc_hd__nor2_1 \u_dac_dsm/_400_  (.A(\u_dac_dsm/_158_ ),
    .B(\u_dac_dsm/_185_ ),
    .Y(\u_dac_dsm/_186_ ));
 sky130_fd_sc_hd__mux2_1 \u_dac_dsm/_401_  (.A0(\u_dac_dsm/e2[19] ),
    .A1(\u_dac_dsm/e1[19] ),
    .S(\u_dac_dsm/net11 ),
    .X(\u_dac_dsm/_057_ ));
 sky130_fd_sc_hd__a21oi_1 \u_dac_dsm/_402_  (.A1(\u_dac_dsm/_184_ ),
    .A2(\u_dac_dsm/_186_ ),
    .B1(\u_dac_dsm/_158_ ),
    .Y(\u_dac_dsm/_187_ ));
 sky130_fd_sc_hd__maj3_1 \u_dac_dsm/_403_  (.A(\u_dac_dsm/_151_ ),
    .B(\u_dac_dsm/_153_ ),
    .C(\u_dac_dsm/_187_ ),
    .X(\u_dac_dsm/_188_ ));
 sky130_fd_sc_hd__a21oi_1 \u_dac_dsm/_404_  (.A1(\u_dac_dsm/_147_ ),
    .A2(\u_dac_dsm/_188_ ),
    .B1(\u_dac_dsm/_148_ ),
    .Y(\u_dac_dsm/_189_ ));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 \u_dac_dsm/_405_  (.A(\u_dac_dsm/_189_ ),
    .SLEEP(\u_dac_dsm/_139_ ),
    .X(\u_dac_dsm/_190_ ));
 sky130_fd_sc_hd__xor2_1 \u_dac_dsm/_406_  (.A(\u_dac_dsm/_129_ ),
    .B(\u_dac_dsm/_131_ ),
    .X(\u_dac_dsm/_191_ ));
 sky130_fd_sc_hd__o21ai_0 \u_dac_dsm/_407_  (.A1(\u_dac_dsm/_138_ ),
    .A2(\u_dac_dsm/_190_ ),
    .B1(\u_dac_dsm/_191_ ),
    .Y(\u_dac_dsm/_192_ ));
 sky130_fd_sc_hd__xnor2_1 \u_dac_dsm/_408_  (.A(\u_dac_dsm/_112_ ),
    .B(\u_dac_dsm/_114_ ),
    .Y(\u_dac_dsm/_193_ ));
 sky130_fd_sc_hd__a21oi_1 \u_dac_dsm/_409_  (.A1(\u_dac_dsm/_132_ ),
    .A2(\u_dac_dsm/_192_ ),
    .B1(\u_dac_dsm/_193_ ),
    .Y(\u_dac_dsm/_194_ ));
 sky130_fd_sc_hd__nand3_1 \u_dac_dsm/_410_  (.A(\u_dac_dsm/_127_ ),
    .B(\u_dac_dsm/_128_ ),
    .C(\u_dac_dsm/_194_ ),
    .Y(\u_dac_dsm/_195_ ));
 sky130_fd_sc_hd__xnor2_1 \u_dac_dsm/_411_  (.A(\u_dac_dsm/_094_ ),
    .B(\u_dac_dsm/_096_ ),
    .Y(\u_dac_dsm/_196_ ));
 sky130_fd_sc_hd__nor2_1 \u_dac_dsm/_412_  (.A(\u_dac_dsm/_062_ ),
    .B(\u_dac_dsm/e1[15] ),
    .Y(\u_dac_dsm/_071_ ));
 sky130_fd_sc_hd__xor2_1 \u_dac_dsm/_413_  (.A(\u_dac_dsm/_118_ ),
    .B(\u_dac_dsm/_196_ ),
    .X(\u_dac_dsm/_197_ ));
 sky130_fd_sc_hd__lpflow_inputiso1p_1 \u_dac_dsm/_414_  (.A(\u_dac_dsm/_195_ ),
    .SLEEP(\u_dac_dsm/_197_ ),
    .X(\u_dac_dsm/_198_ ));
 sky130_fd_sc_hd__nor2_1 \u_dac_dsm/_415_  (.A(\u_dac_dsm/_126_ ),
    .B(\u_dac_dsm/_198_ ),
    .Y(\u_dac_dsm/_199_ ));
 sky130_fd_sc_hd__and3_1 \u_dac_dsm/_416_  (.A(\u_dac_dsm/_124_ ),
    .B(\u_dac_dsm/_125_ ),
    .C(\u_dac_dsm/_199_ ),
    .X(\u_dac_dsm/_200_ ));
 sky130_fd_sc_hd__xnor2_1 \u_dac_dsm/_417_  (.A(\u_dac_dsm/e2[17] ),
    .B(\u_dac_dsm/e1[16] ),
    .Y(\u_dac_dsm/_201_ ));
 sky130_fd_sc_hd__nor2_1 \u_dac_dsm/_418_  (.A(\u_dac_dsm/x_in_r[16] ),
    .B(\u_dac_dsm/_201_ ),
    .Y(\u_dac_dsm/_202_ ));
 sky130_fd_sc_hd__and2_0 \u_dac_dsm/_419_  (.A(\u_dac_dsm/x_in_r[16] ),
    .B(\u_dac_dsm/_201_ ),
    .X(\u_dac_dsm/_203_ ));
 sky130_fd_sc_hd__a21oi_1 \u_dac_dsm/_420_  (.A1(\u_dac_dsm/_062_ ),
    .A2(\u_dac_dsm/e1[15] ),
    .B1(\u_dac_dsm/x_in_r[16] ),
    .Y(\u_dac_dsm/_204_ ));
 sky130_fd_sc_hd__nor4_1 \u_dac_dsm/_421_  (.A(\u_dac_dsm/_071_ ),
    .B(\u_dac_dsm/_202_ ),
    .C(\u_dac_dsm/_203_ ),
    .D(\u_dac_dsm/_204_ ),
    .Y(\u_dac_dsm/_205_ ));
 sky130_fd_sc_hd__o22ai_1 \u_dac_dsm/_422_  (.A1(\u_dac_dsm/_202_ ),
    .A2(\u_dac_dsm/_203_ ),
    .B1(\u_dac_dsm/_204_ ),
    .B2(\u_dac_dsm/_071_ ),
    .Y(\u_dac_dsm/_206_ ));
 sky130_fd_sc_hd__xnor2_1 \u_dac_dsm/_423_  (.A(\u_dac_dsm/e2[16] ),
    .B(\u_dac_dsm/e1[15] ),
    .Y(\u_dac_dsm/_072_ ));
 sky130_fd_sc_hd__nand2b_1 \u_dac_dsm/_424_  (.A_N(\u_dac_dsm/_205_ ),
    .B(\u_dac_dsm/_206_ ),
    .Y(\u_dac_dsm/_207_ ));
 sky130_fd_sc_hd__maj3_1 \u_dac_dsm/_425_  (.A(\u_dac_dsm/_073_ ),
    .B(\u_dac_dsm/_077_ ),
    .C(\u_dac_dsm/_123_ ),
    .X(\u_dac_dsm/_208_ ));
 sky130_fd_sc_hd__xnor2_1 \u_dac_dsm/_426_  (.A(\u_dac_dsm/_207_ ),
    .B(\u_dac_dsm/_208_ ),
    .Y(\u_dac_dsm/_209_ ));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 \u_dac_dsm/_427_  (.A(\u_dac_dsm/e2[18] ),
    .SLEEP(\u_dac_dsm/e1[17] ),
    .X(\u_dac_dsm/_210_ ));
 sky130_fd_sc_hd__xnor2_1 \u_dac_dsm/_428_  (.A(\u_dac_dsm/e2[18] ),
    .B(\u_dac_dsm/e1[17] ),
    .Y(\u_dac_dsm/_211_ ));
 sky130_fd_sc_hd__xnor2_1 \u_dac_dsm/_429_  (.A(\u_dac_dsm/_058_ ),
    .B(\u_dac_dsm/_211_ ),
    .Y(\u_dac_dsm/_212_ ));
 sky130_fd_sc_hd__clkinv_1 \u_dac_dsm/_430_  (.A(\u_dac_dsm/_212_ ),
    .Y(\u_dac_dsm/_213_ ));
 sky130_fd_sc_hd__maj3_1 \u_dac_dsm/_431_  (.A(\u_dac_dsm/_058_ ),
    .B(\u_dac_dsm/e2[17] ),
    .C(\u_dac_dsm/_069_ ),
    .X(\u_dac_dsm/_214_ ));
 sky130_fd_sc_hd__xnor2_1 \u_dac_dsm/_432_  (.A(\u_dac_dsm/_212_ ),
    .B(\u_dac_dsm/_214_ ),
    .Y(\u_dac_dsm/_215_ ));
 sky130_fd_sc_hd__o21ai_0 \u_dac_dsm/_433_  (.A1(\u_dac_dsm/_205_ ),
    .A2(\u_dac_dsm/_208_ ),
    .B1(\u_dac_dsm/_206_ ),
    .Y(\u_dac_dsm/_216_ ));
 sky130_fd_sc_hd__xnor2_1 \u_dac_dsm/_434_  (.A(\u_dac_dsm/_058_ ),
    .B(\u_dac_dsm/_072_ ),
    .Y(\u_dac_dsm/_073_ ));
 sky130_fd_sc_hd__xnor2_1 \u_dac_dsm/_435_  (.A(\u_dac_dsm/_215_ ),
    .B(\u_dac_dsm/_216_ ),
    .Y(\u_dac_dsm/_217_ ));
 sky130_fd_sc_hd__nand3_1 \u_dac_dsm/_436_  (.A(\u_dac_dsm/_200_ ),
    .B(\u_dac_dsm/_209_ ),
    .C(\u_dac_dsm/_217_ ),
    .Y(\u_dac_dsm/_218_ ));
 sky130_fd_sc_hd__a21oi_1 \u_dac_dsm/_437_  (.A1(\u_dac_dsm/_200_ ),
    .A2(\u_dac_dsm/_209_ ),
    .B1(\u_dac_dsm/_217_ ),
    .Y(\u_dac_dsm/_219_ ));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 \u_dac_dsm/_438_  (.A(\u_dac_dsm/_218_ ),
    .SLEEP(\u_dac_dsm/_219_ ),
    .X(\u_dac_dsm/_220_ ));
 sky130_fd_sc_hd__maj3_1 \u_dac_dsm/_439_  (.A(\u_dac_dsm/_213_ ),
    .B(\u_dac_dsm/_214_ ),
    .C(\u_dac_dsm/_216_ ),
    .X(\u_dac_dsm/_221_ ));
 sky130_fd_sc_hd__xnor2_1 \u_dac_dsm/_440_  (.A(\u_dac_dsm/e2[19] ),
    .B(\u_dac_dsm/e1[18] ),
    .Y(\u_dac_dsm/_222_ ));
 sky130_fd_sc_hd__nor3b_1 \u_dac_dsm/_441_  (.A(\u_dac_dsm/x_in_r[16] ),
    .B(\u_dac_dsm/e2[18] ),
    .C_N(\u_dac_dsm/e1[17] ),
    .Y(\u_dac_dsm/_223_ ));
 sky130_fd_sc_hd__a21oi_1 \u_dac_dsm/_442_  (.A1(\u_dac_dsm/x_in_r[16] ),
    .A2(\u_dac_dsm/_210_ ),
    .B1(\u_dac_dsm/_223_ ),
    .Y(\u_dac_dsm/_224_ ));
 sky130_fd_sc_hd__xnor2_1 \u_dac_dsm/_443_  (.A(\u_dac_dsm/_222_ ),
    .B(\u_dac_dsm/_224_ ),
    .Y(\u_dac_dsm/_225_ ));
 sky130_fd_sc_hd__xnor2_1 \u_dac_dsm/_444_  (.A(\u_dac_dsm/_221_ ),
    .B(\u_dac_dsm/_225_ ),
    .Y(\u_dac_dsm/_226_ ));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 \u_dac_dsm/_445_  (.A(\u_dac_dsm/e1[14] ),
    .SLEEP(\u_dac_dsm/e2[15] ),
    .X(\u_dac_dsm/_074_ ));
 sky130_fd_sc_hd__xnor2_1 \u_dac_dsm/_446_  (.A(\u_dac_dsm/_218_ ),
    .B(\u_dac_dsm/_226_ ),
    .Y(\u_dac_dsm/_227_ ));
 sky130_fd_sc_hd__nor3_1 \u_dac_dsm/_447_  (.A(\u_dac_dsm/_124_ ),
    .B(\u_dac_dsm/_125_ ),
    .C(\u_dac_dsm/_199_ ),
    .Y(\u_dac_dsm/_228_ ));
 sky130_fd_sc_hd__xor2_1 \u_dac_dsm/_448_  (.A(\u_dac_dsm/_125_ ),
    .B(\u_dac_dsm/_199_ ),
    .X(\u_dac_dsm/_229_ ));
 sky130_fd_sc_hd__lpflow_inputiso1p_1 \u_dac_dsm/_449_  (.A(\u_dac_dsm/_200_ ),
    .SLEEP(\u_dac_dsm/_228_ ),
    .X(\u_dac_dsm/_230_ ));
 sky130_fd_sc_hd__xnor2_1 \u_dac_dsm/_450_  (.A(\u_dac_dsm/_200_ ),
    .B(\u_dac_dsm/_209_ ),
    .Y(\u_dac_dsm/_231_ ));
 sky130_fd_sc_hd__a21oi_1 \u_dac_dsm/_451_  (.A1(\u_dac_dsm/_230_ ),
    .A2(\u_dac_dsm/_231_ ),
    .B1(\u_dac_dsm/_227_ ),
    .Y(\u_dac_dsm/_232_ ));
 sky130_fd_sc_hd__nand2_1 \u_dac_dsm/_452_  (.A(\u_dac_dsm/_124_ ),
    .B(\u_dac_dsm/_229_ ),
    .Y(\u_dac_dsm/_233_ ));
 sky130_fd_sc_hd__nand2_1 \u_dac_dsm/_453_  (.A(\u_dac_dsm/_227_ ),
    .B(\u_dac_dsm/_233_ ),
    .Y(\u_dac_dsm/_234_ ));
 sky130_fd_sc_hd__o21ai_0 \u_dac_dsm/_454_  (.A1(\u_dac_dsm/_231_ ),
    .A2(\u_dac_dsm/_233_ ),
    .B1(\u_dac_dsm/_227_ ),
    .Y(\u_dac_dsm/_235_ ));
 sky130_fd_sc_hd__o211ai_1 \u_dac_dsm/_455_  (.A1(\u_dac_dsm/_220_ ),
    .A2(\u_dac_dsm/_232_ ),
    .B1(\u_dac_dsm/_235_ ),
    .C1(\u_dac_dsm/net11 ),
    .Y(\u_dac_dsm/_236_ ));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 \u_dac_dsm/_456_  (.A(\u_dac_dsm/e2[15] ),
    .SLEEP(\u_dac_dsm/e1[14] ),
    .X(\u_dac_dsm/_075_ ));
 sky130_fd_sc_hd__o21a_1 \u_dac_dsm/_457_  (.A1(\u_dac_dsm/e1[19] ),
    .A2(\u_dac_dsm/net11 ),
    .B1(\u_dac_dsm/_236_ ),
    .X(\u_dac_dsm/_056_ ));
 sky130_fd_sc_hd__nor2_1 \u_dac_dsm/_458_  (.A(\u_dac_dsm/net12 ),
    .B(dac_bs),
    .Y(\u_dac_dsm/_237_ ));
 sky130_fd_sc_hd__a21oi_1 \u_dac_dsm/_459_  (.A1(\u_dac_dsm/net12 ),
    .A2(\u_dac_dsm/_227_ ),
    .B1(\u_dac_dsm/_237_ ),
    .Y(\u_dac_dsm/_055_ ));
 sky130_fd_sc_hd__mux2_1 \u_dac_dsm/_460_  (.A0(\u_dac_dsm/e2[0] ),
    .A1(\u_dac_dsm/e1[0] ),
    .S(\u_dac_dsm/net12 ),
    .X(\u_dac_dsm/_054_ ));
 sky130_fd_sc_hd__nand2_1 \u_dac_dsm/_461_  (.A(\u_dac_dsm/net12 ),
    .B(\u_dac_dsm/e1[1] ),
    .Y(\u_dac_dsm/_238_ ));
 sky130_fd_sc_hd__o21ai_0 \u_dac_dsm/_462_  (.A1(\u_dac_dsm/net12 ),
    .A2(\u_dac_dsm/_059_ ),
    .B1(\u_dac_dsm/_238_ ),
    .Y(\u_dac_dsm/_053_ ));
 sky130_fd_sc_hd__mux2_1 \u_dac_dsm/_463_  (.A0(\u_dac_dsm/e2[2] ),
    .A1(\u_dac_dsm/e1[2] ),
    .S(\u_dac_dsm/net12 ),
    .X(\u_dac_dsm/_052_ ));
 sky130_fd_sc_hd__mux2_1 \u_dac_dsm/_464_  (.A0(\u_dac_dsm/e2[3] ),
    .A1(\u_dac_dsm/e1[3] ),
    .S(\u_dac_dsm/net12 ),
    .X(\u_dac_dsm/_051_ ));
 sky130_fd_sc_hd__nand2_1 \u_dac_dsm/_465_  (.A(\u_dac_dsm/net11 ),
    .B(\u_dac_dsm/e1[4] ),
    .Y(\u_dac_dsm/_239_ ));
 sky130_fd_sc_hd__o21ai_0 \u_dac_dsm/_466_  (.A1(\u_dac_dsm/net12 ),
    .A2(\u_dac_dsm/_060_ ),
    .B1(\u_dac_dsm/_239_ ),
    .Y(\u_dac_dsm/_050_ ));
 sky130_fd_sc_hd__nor2_1 \u_dac_dsm/_467_  (.A(\u_dac_dsm/x_in_r[15] ),
    .B(\u_dac_dsm/_074_ ),
    .Y(\u_dac_dsm/_076_ ));
 sky130_fd_sc_hd__mux2_1 \u_dac_dsm/_468_  (.A0(\u_dac_dsm/e2[5] ),
    .A1(\u_dac_dsm/e1[5] ),
    .S(\u_dac_dsm/net11 ),
    .X(\u_dac_dsm/_049_ ));
 sky130_fd_sc_hd__mux2_1 \u_dac_dsm/_469_  (.A0(\u_dac_dsm/e2[6] ),
    .A1(\u_dac_dsm/e1[6] ),
    .S(\u_dac_dsm/net11 ),
    .X(\u_dac_dsm/_048_ ));
 sky130_fd_sc_hd__mux2_1 \u_dac_dsm/_470_  (.A0(\u_dac_dsm/e2[7] ),
    .A1(\u_dac_dsm/e1[7] ),
    .S(\u_dac_dsm/net11 ),
    .X(\u_dac_dsm/_047_ ));
 sky130_fd_sc_hd__nand2_1 \u_dac_dsm/_471_  (.A(\u_dac_dsm/net11 ),
    .B(\u_dac_dsm/e1[8] ),
    .Y(\u_dac_dsm/_240_ ));
 sky130_fd_sc_hd__o21ai_0 \u_dac_dsm/_472_  (.A1(\u_dac_dsm/net11 ),
    .A2(\u_dac_dsm/_061_ ),
    .B1(\u_dac_dsm/_240_ ),
    .Y(\u_dac_dsm/_046_ ));
 sky130_fd_sc_hd__nor2_1 \u_dac_dsm/_473_  (.A(\u_dac_dsm/net11 ),
    .B(\u_dac_dsm/e2[9] ),
    .Y(\u_dac_dsm/_241_ ));
 sky130_fd_sc_hd__a21oi_1 \u_dac_dsm/_474_  (.A1(\u_dac_dsm/net11 ),
    .A2(\u_dac_dsm/_066_ ),
    .B1(\u_dac_dsm/_241_ ),
    .Y(\u_dac_dsm/_045_ ));
 sky130_fd_sc_hd__mux2_1 \u_dac_dsm/_475_  (.A0(\u_dac_dsm/e2[10] ),
    .A1(\u_dac_dsm/e1[10] ),
    .S(\u_dac_dsm/net11 ),
    .X(\u_dac_dsm/_044_ ));
 sky130_fd_sc_hd__mux2_1 \u_dac_dsm/_476_  (.A0(\u_dac_dsm/e2[11] ),
    .A1(\u_dac_dsm/e1[11] ),
    .S(\u_dac_dsm/net11 ),
    .X(\u_dac_dsm/_043_ ));
 sky130_fd_sc_hd__nor2_1 \u_dac_dsm/_477_  (.A(\u_dac_dsm/net11 ),
    .B(\u_dac_dsm/e2[12] ),
    .Y(\u_dac_dsm/_242_ ));
 sky130_fd_sc_hd__clkinv_1 \u_dac_dsm/_478_  (.A(\u_dac_dsm/e2[4] ),
    .Y(\u_dac_dsm/_060_ ));
 sky130_fd_sc_hd__nor2_1 \u_dac_dsm/_479_  (.A(\u_dac_dsm/_075_ ),
    .B(\u_dac_dsm/_076_ ),
    .Y(\u_dac_dsm/_077_ ));
 sky130_fd_sc_hd__a21oi_1 \u_dac_dsm/_480_  (.A1(\u_dac_dsm/net11 ),
    .A2(\u_dac_dsm/_067_ ),
    .B1(\u_dac_dsm/_242_ ),
    .Y(\u_dac_dsm/_042_ ));
 sky130_fd_sc_hd__mux2_1 \u_dac_dsm/_481_  (.A0(\u_dac_dsm/e2[13] ),
    .A1(\u_dac_dsm/e1[13] ),
    .S(\u_dac_dsm/net11 ),
    .X(\u_dac_dsm/_041_ ));
 sky130_fd_sc_hd__mux2_1 \u_dac_dsm/_482_  (.A0(\u_dac_dsm/e2[14] ),
    .A1(\u_dac_dsm/e1[14] ),
    .S(\u_dac_dsm/net11 ),
    .X(\u_dac_dsm/_040_ ));
 sky130_fd_sc_hd__mux2_1 \u_dac_dsm/_483_  (.A0(\u_dac_dsm/e2[15] ),
    .A1(\u_dac_dsm/e1[15] ),
    .S(\u_dac_dsm/net11 ),
    .X(\u_dac_dsm/_039_ ));
 sky130_fd_sc_hd__nand2_1 \u_dac_dsm/_484_  (.A(\u_dac_dsm/net11 ),
    .B(\u_dac_dsm/e1[16] ),
    .Y(\u_dac_dsm/_243_ ));
 sky130_fd_sc_hd__o21ai_0 \u_dac_dsm/_485_  (.A1(\u_dac_dsm/net11 ),
    .A2(\u_dac_dsm/_062_ ),
    .B1(\u_dac_dsm/_243_ ),
    .Y(\u_dac_dsm/_038_ ));
 sky130_fd_sc_hd__mux2_1 \u_dac_dsm/_486_  (.A0(\u_dac_dsm/e2[17] ),
    .A1(\u_dac_dsm/e1[17] ),
    .S(\u_dac_dsm/net11 ),
    .X(\u_dac_dsm/_037_ ));
 sky130_fd_sc_hd__mux2_1 \u_dac_dsm/_487_  (.A0(\u_dac_dsm/e2[18] ),
    .A1(\u_dac_dsm/e1[18] ),
    .S(\u_dac_dsm/net11 ),
    .X(\u_dac_dsm/_036_ ));
 sky130_fd_sc_hd__nand2b_1 \u_dac_dsm/_488_  (.A_N(\u_dac_dsm/e2[0] ),
    .B(\u_dac_dsm/x_in_r[0] ),
    .Y(\u_dac_dsm/_244_ ));
 sky130_fd_sc_hd__nor2_1 \u_dac_dsm/_489_  (.A(\u_dac_dsm/net12 ),
    .B(\u_dac_dsm/e1[0] ),
    .Y(\u_dac_dsm/_245_ ));
 sky130_fd_sc_hd__xor2_1 \u_dac_dsm/_490_  (.A(\u_dac_dsm/_073_ ),
    .B(\u_dac_dsm/_077_ ),
    .X(\u_dac_dsm/_078_ ));
 sky130_fd_sc_hd__a31oi_1 \u_dac_dsm/_491_  (.A1(\u_dac_dsm/net12 ),
    .A2(\u_dac_dsm/_179_ ),
    .A3(\u_dac_dsm/_244_ ),
    .B1(\u_dac_dsm/_245_ ),
    .Y(\u_dac_dsm/_035_ ));
 sky130_fd_sc_hd__xnor2_1 \u_dac_dsm/_492_  (.A(\u_dac_dsm/_178_ ),
    .B(\u_dac_dsm/_179_ ),
    .Y(\u_dac_dsm/_246_ ));
 sky130_fd_sc_hd__nor2_1 \u_dac_dsm/_493_  (.A(\u_dac_dsm/net12 ),
    .B(\u_dac_dsm/e1[1] ),
    .Y(\u_dac_dsm/_247_ ));
 sky130_fd_sc_hd__a21oi_1 \u_dac_dsm/_494_  (.A1(\u_dac_dsm/net12 ),
    .A2(\u_dac_dsm/_246_ ),
    .B1(\u_dac_dsm/_247_ ),
    .Y(\u_dac_dsm/_034_ ));
 sky130_fd_sc_hd__xor2_1 \u_dac_dsm/_495_  (.A(\u_dac_dsm/_176_ ),
    .B(\u_dac_dsm/_180_ ),
    .X(\u_dac_dsm/_248_ ));
 sky130_fd_sc_hd__nor2_1 \u_dac_dsm/_496_  (.A(\u_dac_dsm/net12 ),
    .B(\u_dac_dsm/e1[2] ),
    .Y(\u_dac_dsm/_249_ ));
 sky130_fd_sc_hd__a21oi_1 \u_dac_dsm/_497_  (.A1(\u_dac_dsm/net12 ),
    .A2(\u_dac_dsm/_248_ ),
    .B1(\u_dac_dsm/_249_ ),
    .Y(\u_dac_dsm/_033_ ));
 sky130_fd_sc_hd__nor2_1 \u_dac_dsm/_498_  (.A(\u_dac_dsm/net12 ),
    .B(\u_dac_dsm/e1[3] ),
    .Y(\u_dac_dsm/_250_ ));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 \u_dac_dsm/_499_  (.A(\u_dac_dsm/_171_ ),
    .SLEEP(\u_dac_dsm/_172_ ),
    .X(\u_dac_dsm/_251_ ));
 sky130_fd_sc_hd__xor2_1 \u_dac_dsm/_500_  (.A(\u_dac_dsm/_181_ ),
    .B(\u_dac_dsm/_251_ ),
    .X(\u_dac_dsm/_252_ ));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 \u_dac_dsm/_501_  (.A(\u_dac_dsm/e1[13] ),
    .SLEEP(\u_dac_dsm/e2[14] ),
    .X(\u_dac_dsm/_079_ ));
 sky130_fd_sc_hd__a21oi_1 \u_dac_dsm/_502_  (.A1(\u_dac_dsm/net12 ),
    .A2(\u_dac_dsm/_252_ ),
    .B1(\u_dac_dsm/_250_ ),
    .Y(\u_dac_dsm/_032_ ));
 sky130_fd_sc_hd__xor2_1 \u_dac_dsm/_503_  (.A(\u_dac_dsm/_164_ ),
    .B(\u_dac_dsm/_182_ ),
    .X(\u_dac_dsm/_253_ ));
 sky130_fd_sc_hd__nor2_1 \u_dac_dsm/_504_  (.A(\u_dac_dsm/net11 ),
    .B(\u_dac_dsm/e1[4] ),
    .Y(\u_dac_dsm/_254_ ));
 sky130_fd_sc_hd__a21oi_1 \u_dac_dsm/_505_  (.A1(\u_dac_dsm/net12 ),
    .A2(\u_dac_dsm/_253_ ),
    .B1(\u_dac_dsm/_254_ ),
    .Y(\u_dac_dsm/_031_ ));
 sky130_fd_sc_hd__xnor2_1 \u_dac_dsm/_506_  (.A(\u_dac_dsm/_184_ ),
    .B(\u_dac_dsm/_186_ ),
    .Y(\u_dac_dsm/_255_ ));
 sky130_fd_sc_hd__nor2_1 \u_dac_dsm/_507_  (.A(\u_dac_dsm/net11 ),
    .B(\u_dac_dsm/e1[5] ),
    .Y(\u_dac_dsm/_256_ ));
 sky130_fd_sc_hd__a21oi_1 \u_dac_dsm/_508_  (.A1(\u_dac_dsm/net11 ),
    .A2(\u_dac_dsm/_255_ ),
    .B1(\u_dac_dsm/_256_ ),
    .Y(\u_dac_dsm/_030_ ));
 sky130_fd_sc_hd__xnor2_1 \u_dac_dsm/_509_  (.A(\u_dac_dsm/_154_ ),
    .B(\u_dac_dsm/_187_ ),
    .Y(\u_dac_dsm/_257_ ));
 sky130_fd_sc_hd__nor2_1 \u_dac_dsm/_510_  (.A(\u_dac_dsm/net11 ),
    .B(\u_dac_dsm/e1[6] ),
    .Y(\u_dac_dsm/_258_ ));
 sky130_fd_sc_hd__a21oi_1 \u_dac_dsm/_511_  (.A1(\u_dac_dsm/net11 ),
    .A2(\u_dac_dsm/_257_ ),
    .B1(\u_dac_dsm/_258_ ),
    .Y(\u_dac_dsm/_029_ ));
 sky130_fd_sc_hd__nand2b_1 \u_dac_dsm/_512_  (.A_N(\u_dac_dsm/e1[13] ),
    .B(\u_dac_dsm/e2[14] ),
    .Y(\u_dac_dsm/_080_ ));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 \u_dac_dsm/_513_  (.A(\u_dac_dsm/_147_ ),
    .SLEEP(\u_dac_dsm/_148_ ),
    .X(\u_dac_dsm/_259_ ));
 sky130_fd_sc_hd__nor2_1 \u_dac_dsm/_514_  (.A(\u_dac_dsm/net11 ),
    .B(\u_dac_dsm/e1[7] ),
    .Y(\u_dac_dsm/_260_ ));
 sky130_fd_sc_hd__xor2_1 \u_dac_dsm/_515_  (.A(\u_dac_dsm/_188_ ),
    .B(\u_dac_dsm/_259_ ),
    .X(\u_dac_dsm/_261_ ));
 sky130_fd_sc_hd__a21oi_1 \u_dac_dsm/_516_  (.A1(\u_dac_dsm/net11 ),
    .A2(\u_dac_dsm/_261_ ),
    .B1(\u_dac_dsm/_260_ ),
    .Y(\u_dac_dsm/_028_ ));
 sky130_fd_sc_hd__xor2_1 \u_dac_dsm/_517_  (.A(\u_dac_dsm/_139_ ),
    .B(\u_dac_dsm/_189_ ),
    .X(\u_dac_dsm/_262_ ));
 sky130_fd_sc_hd__nor2_1 \u_dac_dsm/_518_  (.A(\u_dac_dsm/net11 ),
    .B(\u_dac_dsm/e1[8] ),
    .Y(\u_dac_dsm/_263_ ));
 sky130_fd_sc_hd__a21oi_1 \u_dac_dsm/_519_  (.A1(\u_dac_dsm/net11 ),
    .A2(\u_dac_dsm/_262_ ),
    .B1(\u_dac_dsm/_263_ ),
    .Y(\u_dac_dsm/_027_ ));
 sky130_fd_sc_hd__nor3_1 \u_dac_dsm/_520_  (.A(\u_dac_dsm/_138_ ),
    .B(\u_dac_dsm/_190_ ),
    .C(\u_dac_dsm/_191_ ),
    .Y(\u_dac_dsm/_264_ ));
 sky130_fd_sc_hd__nand2_1 \u_dac_dsm/_521_  (.A(\u_dac_dsm/net11 ),
    .B(\u_dac_dsm/_192_ ),
    .Y(\u_dac_dsm/_265_ ));
 sky130_fd_sc_hd__o22ai_1 \u_dac_dsm/_522_  (.A1(\u_dac_dsm/net11 ),
    .A2(\u_dac_dsm/_066_ ),
    .B1(\u_dac_dsm/_264_ ),
    .B2(\u_dac_dsm/_265_ ),
    .Y(\u_dac_dsm/_026_ ));
 sky130_fd_sc_hd__o21a_1 \u_dac_dsm/_523_  (.A1(\u_dac_dsm/x_in_r[14] ),
    .A2(\u_dac_dsm/_079_ ),
    .B1(\u_dac_dsm/_080_ ),
    .X(\u_dac_dsm/_081_ ));
 sky130_fd_sc_hd__and3_1 \u_dac_dsm/_524_  (.A(\u_dac_dsm/_132_ ),
    .B(\u_dac_dsm/_192_ ),
    .C(\u_dac_dsm/_193_ ),
    .X(\u_dac_dsm/_266_ ));
 sky130_fd_sc_hd__o21ai_0 \u_dac_dsm/_525_  (.A1(\u_dac_dsm/_194_ ),
    .A2(\u_dac_dsm/_266_ ),
    .B1(\u_dac_dsm/net11 ),
    .Y(\u_dac_dsm/_267_ ));
 sky130_fd_sc_hd__o21a_1 \u_dac_dsm/_526_  (.A1(\u_dac_dsm/net11 ),
    .A2(\u_dac_dsm/e1[10] ),
    .B1(\u_dac_dsm/_267_ ),
    .X(\u_dac_dsm/_025_ ));
 sky130_fd_sc_hd__nor2_1 \u_dac_dsm/_527_  (.A(\u_dac_dsm/_115_ ),
    .B(\u_dac_dsm/_194_ ),
    .Y(\u_dac_dsm/_268_ ));
 sky130_fd_sc_hd__xor2_1 \u_dac_dsm/_528_  (.A(\u_dac_dsm/_128_ ),
    .B(\u_dac_dsm/_268_ ),
    .X(\u_dac_dsm/_269_ ));
 sky130_fd_sc_hd__nor2_1 \u_dac_dsm/_529_  (.A(\u_dac_dsm/net11 ),
    .B(\u_dac_dsm/e1[11] ),
    .Y(\u_dac_dsm/_270_ ));
 sky130_fd_sc_hd__a21oi_1 \u_dac_dsm/_530_  (.A1(dac_en),
    .A2(\u_dac_dsm/_269_ ),
    .B1(\u_dac_dsm/_270_ ),
    .Y(\u_dac_dsm/_024_ ));
 sky130_fd_sc_hd__a21oi_1 \u_dac_dsm/_531_  (.A1(\u_dac_dsm/_128_ ),
    .A2(\u_dac_dsm/_194_ ),
    .B1(\u_dac_dsm/_127_ ),
    .Y(\u_dac_dsm/_271_ ));
 sky130_fd_sc_hd__nand2_1 \u_dac_dsm/_532_  (.A(dac_en),
    .B(\u_dac_dsm/_195_ ),
    .Y(\u_dac_dsm/_272_ ));
 sky130_fd_sc_hd__o22ai_1 \u_dac_dsm/_533_  (.A1(\u_dac_dsm/net12 ),
    .A2(\u_dac_dsm/_067_ ),
    .B1(\u_dac_dsm/_271_ ),
    .B2(\u_dac_dsm/_272_ ),
    .Y(\u_dac_dsm/_023_ ));
 sky130_fd_sc_hd__o21ai_0 \u_dac_dsm/_534_  (.A1(\u_dac_dsm/_074_ ),
    .A2(\u_dac_dsm/_075_ ),
    .B1(\u_dac_dsm/x_in_r[15] ),
    .Y(\u_dac_dsm/_082_ ));
 sky130_fd_sc_hd__nand2_1 \u_dac_dsm/_535_  (.A(\u_dac_dsm/_195_ ),
    .B(\u_dac_dsm/_197_ ),
    .Y(\u_dac_dsm/_273_ ));
 sky130_fd_sc_hd__nand2_1 \u_dac_dsm/_536_  (.A(\u_dac_dsm/_198_ ),
    .B(\u_dac_dsm/_273_ ),
    .Y(\u_dac_dsm/_274_ ));
 sky130_fd_sc_hd__nor2_1 \u_dac_dsm/_537_  (.A(\u_dac_dsm/net11 ),
    .B(\u_dac_dsm/e1[13] ),
    .Y(\u_dac_dsm/_275_ ));
 sky130_fd_sc_hd__a21oi_1 \u_dac_dsm/_538_  (.A1(\u_dac_dsm/net11 ),
    .A2(\u_dac_dsm/_274_ ),
    .B1(\u_dac_dsm/_275_ ),
    .Y(\u_dac_dsm/_022_ ));
 sky130_fd_sc_hd__xnor2_1 \u_dac_dsm/_539_  (.A(\u_dac_dsm/_126_ ),
    .B(\u_dac_dsm/_198_ ),
    .Y(\u_dac_dsm/_276_ ));
 sky130_fd_sc_hd__nor2_1 \u_dac_dsm/_540_  (.A(\u_dac_dsm/net11 ),
    .B(\u_dac_dsm/e1[14] ),
    .Y(\u_dac_dsm/_277_ ));
 sky130_fd_sc_hd__a21oi_1 \u_dac_dsm/_541_  (.A1(\u_dac_dsm/net11 ),
    .A2(\u_dac_dsm/_276_ ),
    .B1(\u_dac_dsm/_277_ ),
    .Y(\u_dac_dsm/_021_ ));
 sky130_fd_sc_hd__nor2_1 \u_dac_dsm/_542_  (.A(\u_dac_dsm/net11 ),
    .B(\u_dac_dsm/e1[15] ),
    .Y(\u_dac_dsm/_278_ ));
 sky130_fd_sc_hd__a21oi_1 \u_dac_dsm/_543_  (.A1(\u_dac_dsm/net11 ),
    .A2(\u_dac_dsm/_229_ ),
    .B1(\u_dac_dsm/_278_ ),
    .Y(\u_dac_dsm/_020_ ));
 sky130_fd_sc_hd__nand2b_1 \u_dac_dsm/_544_  (.A_N(\u_dac_dsm/_230_ ),
    .B(\u_dac_dsm/_233_ ),
    .Y(\u_dac_dsm/_279_ ));
 sky130_fd_sc_hd__o21ai_0 \u_dac_dsm/_545_  (.A1(\u_dac_dsm/_075_ ),
    .A2(\u_dac_dsm/_077_ ),
    .B1(\u_dac_dsm/_082_ ),
    .Y(\u_dac_dsm/_083_ ));
 sky130_fd_sc_hd__xnor2_1 \u_dac_dsm/_546_  (.A(\u_dac_dsm/_227_ ),
    .B(\u_dac_dsm/_279_ ),
    .Y(\u_dac_dsm/_280_ ));
 sky130_fd_sc_hd__nor2_1 \u_dac_dsm/_547_  (.A(\u_dac_dsm/net11 ),
    .B(\u_dac_dsm/e1[16] ),
    .Y(\u_dac_dsm/_281_ ));
 sky130_fd_sc_hd__a21oi_1 \u_dac_dsm/_548_  (.A1(\u_dac_dsm/net11 ),
    .A2(\u_dac_dsm/_280_ ),
    .B1(\u_dac_dsm/_281_ ),
    .Y(\u_dac_dsm/_019_ ));
 sky130_fd_sc_hd__nor2_1 \u_dac_dsm/_549_  (.A(\u_dac_dsm/net11 ),
    .B(\u_dac_dsm/e1[17] ),
    .Y(\u_dac_dsm/_282_ ));
 sky130_fd_sc_hd__o21ai_0 \u_dac_dsm/_550_  (.A1(\u_dac_dsm/_227_ ),
    .A2(\u_dac_dsm/_230_ ),
    .B1(\u_dac_dsm/_234_ ),
    .Y(\u_dac_dsm/_283_ ));
 sky130_fd_sc_hd__xnor2_1 \u_dac_dsm/_551_  (.A(\u_dac_dsm/_231_ ),
    .B(\u_dac_dsm/_283_ ),
    .Y(\u_dac_dsm/_284_ ));
 sky130_fd_sc_hd__a21oi_1 \u_dac_dsm/_552_  (.A1(\u_dac_dsm/net11 ),
    .A2(\u_dac_dsm/_284_ ),
    .B1(\u_dac_dsm/_282_ ),
    .Y(\u_dac_dsm/_018_ ));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 \u_dac_dsm/_553_  (.A(\u_dac_dsm/_235_ ),
    .SLEEP(\u_dac_dsm/_232_ ),
    .X(\u_dac_dsm/_285_ ));
 sky130_fd_sc_hd__xnor2_1 \u_dac_dsm/_554_  (.A(\u_dac_dsm/_220_ ),
    .B(\u_dac_dsm/_285_ ),
    .Y(\u_dac_dsm/_286_ ));
 sky130_fd_sc_hd__nor2_1 \u_dac_dsm/_555_  (.A(\u_dac_dsm/net11 ),
    .B(\u_dac_dsm/e1[18] ),
    .Y(\u_dac_dsm/_287_ ));
 sky130_fd_sc_hd__nor2_1 \u_dac_dsm/_556_  (.A(\u_dac_dsm/e2[13] ),
    .B(\u_dac_dsm/_067_ ),
    .Y(\u_dac_dsm/_084_ ));
 sky130_fd_sc_hd__a21oi_1 \u_dac_dsm/_557_  (.A1(\u_dac_dsm/net11 ),
    .A2(\u_dac_dsm/_286_ ),
    .B1(\u_dac_dsm/_287_ ),
    .Y(\u_dac_dsm/_017_ ));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 \u_dac_dsm/_558_  (.A(dac_data[2]),
    .SLEEP(dac_data[1]),
    .X(\u_dac_dsm/_288_ ));
 sky130_fd_sc_hd__xnor2_1 \u_dac_dsm/_559_  (.A(dac_data[1]),
    .B(dac_data[2]),
    .Y(\u_dac_dsm/_289_ ));
 sky130_fd_sc_hd__nor2_1 \u_dac_dsm/_560_  (.A(\u_dac_dsm/net12 ),
    .B(\u_dac_dsm/x_in_r[0] ),
    .Y(\u_dac_dsm/_290_ ));
 sky130_fd_sc_hd__a21oi_1 \u_dac_dsm/_561_  (.A1(\u_dac_dsm/net12 ),
    .A2(\u_dac_dsm/_289_ ),
    .B1(\u_dac_dsm/_290_ ),
    .Y(\u_dac_dsm/_016_ ));
 sky130_fd_sc_hd__xnor2_1 \u_dac_dsm/_562_  (.A(dac_data[3]),
    .B(\u_dac_dsm/_288_ ),
    .Y(\u_dac_dsm/_291_ ));
 sky130_fd_sc_hd__nor2_1 \u_dac_dsm/_563_  (.A(\u_dac_dsm/net12 ),
    .B(\u_dac_dsm/x_in_r[1] ),
    .Y(\u_dac_dsm/_292_ ));
 sky130_fd_sc_hd__a21oi_1 \u_dac_dsm/_564_  (.A1(\u_dac_dsm/net12 ),
    .A2(\u_dac_dsm/_291_ ),
    .B1(\u_dac_dsm/_292_ ),
    .Y(\u_dac_dsm/_015_ ));
 sky130_fd_sc_hd__and2_0 \u_dac_dsm/_565_  (.A(dac_data[4]),
    .B(dac_data[3]),
    .X(\u_dac_dsm/_293_ ));
 sky130_fd_sc_hd__nor2_1 \u_dac_dsm/_566_  (.A(dac_data[4]),
    .B(dac_data[3]),
    .Y(\u_dac_dsm/_294_ ));
 sky130_fd_sc_hd__nand2_1 \u_dac_dsm/_567_  (.A(\u_dac_dsm/e2[13] ),
    .B(\u_dac_dsm/_067_ ),
    .Y(\u_dac_dsm/_085_ ));
 sky130_fd_sc_hd__o21ai_0 \u_dac_dsm/_568_  (.A1(dac_data[1]),
    .A2(dac_data[3]),
    .B1(dac_data[2]),
    .Y(\u_dac_dsm/_295_ ));
 sky130_fd_sc_hd__nor3_1 \u_dac_dsm/_569_  (.A(\u_dac_dsm/_293_ ),
    .B(\u_dac_dsm/_294_ ),
    .C(\u_dac_dsm/_295_ ),
    .Y(\u_dac_dsm/_296_ ));
 sky130_fd_sc_hd__o21ai_0 \u_dac_dsm/_570_  (.A1(\u_dac_dsm/_293_ ),
    .A2(\u_dac_dsm/_294_ ),
    .B1(\u_dac_dsm/_295_ ),
    .Y(\u_dac_dsm/_297_ ));
 sky130_fd_sc_hd__nand2_1 \u_dac_dsm/_571_  (.A(\u_dac_dsm/net12 ),
    .B(\u_dac_dsm/_297_ ),
    .Y(\u_dac_dsm/_298_ ));
 sky130_fd_sc_hd__o22ai_1 \u_dac_dsm/_572_  (.A1(\u_dac_dsm/net12 ),
    .A2(\u_dac_dsm/_063_ ),
    .B1(\u_dac_dsm/_296_ ),
    .B2(\u_dac_dsm/_298_ ),
    .Y(\u_dac_dsm/_014_ ));
 sky130_fd_sc_hd__lpflow_inputiso1p_1 \u_dac_dsm/_573_  (.A(\u_dac_dsm/_293_ ),
    .SLEEP(\u_dac_dsm/_296_ ),
    .X(\u_dac_dsm/_299_ ));
 sky130_fd_sc_hd__nand2_1 \u_dac_dsm/_574_  (.A(dac_data[4]),
    .B(dac_data[5]),
    .Y(\u_dac_dsm/_300_ ));
 sky130_fd_sc_hd__xor2_1 \u_dac_dsm/_575_  (.A(dac_data[4]),
    .B(dac_data[5]),
    .X(\u_dac_dsm/_301_ ));
 sky130_fd_sc_hd__xnor2_1 \u_dac_dsm/_576_  (.A(\u_dac_dsm/_299_ ),
    .B(\u_dac_dsm/_301_ ),
    .Y(\u_dac_dsm/_302_ ));
 sky130_fd_sc_hd__nor2_1 \u_dac_dsm/_577_  (.A(\u_dac_dsm/net12 ),
    .B(\u_dac_dsm/x_in_r[3] ),
    .Y(\u_dac_dsm/_303_ ));
 sky130_fd_sc_hd__o21ai_0 \u_dac_dsm/_578_  (.A1(\u_dac_dsm/x_in_r[13] ),
    .A2(\u_dac_dsm/_084_ ),
    .B1(\u_dac_dsm/_085_ ),
    .Y(\u_dac_dsm/_086_ ));
 sky130_fd_sc_hd__a21oi_1 \u_dac_dsm/_579_  (.A1(\u_dac_dsm/net12 ),
    .A2(\u_dac_dsm/_302_ ),
    .B1(\u_dac_dsm/_303_ ),
    .Y(\u_dac_dsm/_013_ ));
 sky130_fd_sc_hd__a21oi_1 \u_dac_dsm/_580_  (.A1(\u_dac_dsm/_296_ ),
    .A2(\u_dac_dsm/_301_ ),
    .B1(\u_dac_dsm/_293_ ),
    .Y(\u_dac_dsm/_304_ ));
 sky130_fd_sc_hd__nand2_1 \u_dac_dsm/_581_  (.A(\u_dac_dsm/_300_ ),
    .B(\u_dac_dsm/_304_ ),
    .Y(\u_dac_dsm/_305_ ));
 sky130_fd_sc_hd__nand2_1 \u_dac_dsm/_582_  (.A(dac_data[6]),
    .B(dac_data[5]),
    .Y(\u_dac_dsm/_306_ ));
 sky130_fd_sc_hd__xor2_1 \u_dac_dsm/_583_  (.A(dac_data[6]),
    .B(dac_data[5]),
    .X(\u_dac_dsm/_307_ ));
 sky130_fd_sc_hd__nand2_1 \u_dac_dsm/_584_  (.A(\u_dac_dsm/_305_ ),
    .B(\u_dac_dsm/_307_ ),
    .Y(\u_dac_dsm/_308_ ));
 sky130_fd_sc_hd__xnor2_1 \u_dac_dsm/_585_  (.A(\u_dac_dsm/_305_ ),
    .B(\u_dac_dsm/_307_ ),
    .Y(\u_dac_dsm/_309_ ));
 sky130_fd_sc_hd__nor2_1 \u_dac_dsm/_586_  (.A(\u_dac_dsm/net12 ),
    .B(\u_dac_dsm/x_in_r[4] ),
    .Y(\u_dac_dsm/_310_ ));
 sky130_fd_sc_hd__a21oi_1 \u_dac_dsm/_587_  (.A1(\u_dac_dsm/net12 ),
    .A2(\u_dac_dsm/_309_ ),
    .B1(\u_dac_dsm/_310_ ),
    .Y(\u_dac_dsm/_012_ ));
 sky130_fd_sc_hd__nand2_1 \u_dac_dsm/_588_  (.A(\u_dac_dsm/_306_ ),
    .B(\u_dac_dsm/_308_ ),
    .Y(\u_dac_dsm/_311_ ));
 sky130_fd_sc_hd__clkinv_1 \u_dac_dsm/_589_  (.A(\u_dac_dsm/e2[8] ),
    .Y(\u_dac_dsm/_061_ ));
 sky130_fd_sc_hd__nor2_1 \u_dac_dsm/_590_  (.A(\u_dac_dsm/x_in_r[14] ),
    .B(\u_dac_dsm/_080_ ),
    .Y(\u_dac_dsm/_087_ ));
 sky130_fd_sc_hd__nor2_1 \u_dac_dsm/_591_  (.A(dac_data[6]),
    .B(dac_data[7]),
    .Y(\u_dac_dsm/_312_ ));
 sky130_fd_sc_hd__nand2_1 \u_dac_dsm/_592_  (.A(dac_data[6]),
    .B(dac_data[7]),
    .Y(\u_dac_dsm/_313_ ));
 sky130_fd_sc_hd__nor2b_1 \u_dac_dsm/_593_  (.A(\u_dac_dsm/_312_ ),
    .B_N(\u_dac_dsm/_313_ ),
    .Y(\u_dac_dsm/_314_ ));
 sky130_fd_sc_hd__xnor2_1 \u_dac_dsm/_594_  (.A(\u_dac_dsm/_311_ ),
    .B(\u_dac_dsm/_314_ ),
    .Y(\u_dac_dsm/_315_ ));
 sky130_fd_sc_hd__nor2_1 \u_dac_dsm/_595_  (.A(\u_dac_dsm/net12 ),
    .B(\u_dac_dsm/x_in_r[5] ),
    .Y(\u_dac_dsm/_316_ ));
 sky130_fd_sc_hd__a21oi_1 \u_dac_dsm/_596_  (.A1(\u_dac_dsm/net12 ),
    .A2(\u_dac_dsm/_315_ ),
    .B1(\u_dac_dsm/_316_ ),
    .Y(\u_dac_dsm/_011_ ));
 sky130_fd_sc_hd__o211ai_1 \u_dac_dsm/_597_  (.A1(\u_dac_dsm/_308_ ),
    .A2(\u_dac_dsm/_312_ ),
    .B1(\u_dac_dsm/_313_ ),
    .C1(\u_dac_dsm/_306_ ),
    .Y(\u_dac_dsm/_317_ ));
 sky130_fd_sc_hd__and2_0 \u_dac_dsm/_598_  (.A(dac_data[8]),
    .B(dac_data[7]),
    .X(\u_dac_dsm/_318_ ));
 sky130_fd_sc_hd__nor2_1 \u_dac_dsm/_599_  (.A(dac_data[8]),
    .B(dac_data[7]),
    .Y(\u_dac_dsm/_319_ ));
 sky130_fd_sc_hd__nor2_1 \u_dac_dsm/_600_  (.A(\u_dac_dsm/_318_ ),
    .B(\u_dac_dsm/_319_ ),
    .Y(\u_dac_dsm/_320_ ));
 sky130_fd_sc_hd__a2bb2oi_1 \u_dac_dsm/_601_  (.A1_N(\u_dac_dsm/_081_ ),
    .A2_N(\u_dac_dsm/_087_ ),
    .B1(\u_dac_dsm/x_in_r[14] ),
    .B2(\u_dac_dsm/_079_ ),
    .Y(\u_dac_dsm/_088_ ));
 sky130_fd_sc_hd__nand2_1 \u_dac_dsm/_602_  (.A(\u_dac_dsm/_317_ ),
    .B(\u_dac_dsm/_320_ ),
    .Y(\u_dac_dsm/_321_ ));
 sky130_fd_sc_hd__xnor2_1 \u_dac_dsm/_603_  (.A(\u_dac_dsm/_317_ ),
    .B(\u_dac_dsm/_320_ ),
    .Y(\u_dac_dsm/_322_ ));
 sky130_fd_sc_hd__nor2_1 \u_dac_dsm/_604_  (.A(\u_dac_dsm/net12 ),
    .B(\u_dac_dsm/x_in_r[6] ),
    .Y(\u_dac_dsm/_323_ ));
 sky130_fd_sc_hd__a21oi_1 \u_dac_dsm/_605_  (.A1(\u_dac_dsm/net12 ),
    .A2(\u_dac_dsm/_322_ ),
    .B1(\u_dac_dsm/_323_ ),
    .Y(\u_dac_dsm/_010_ ));
 sky130_fd_sc_hd__nand2b_1 \u_dac_dsm/_606_  (.A_N(\u_dac_dsm/_318_ ),
    .B(\u_dac_dsm/_321_ ),
    .Y(\u_dac_dsm/_324_ ));
 sky130_fd_sc_hd__nor2_1 \u_dac_dsm/_607_  (.A(dac_data[8]),
    .B(dac_data[9]),
    .Y(\u_dac_dsm/_325_ ));
 sky130_fd_sc_hd__nand2_1 \u_dac_dsm/_608_  (.A(dac_data[8]),
    .B(dac_data[9]),
    .Y(\u_dac_dsm/_326_ ));
 sky130_fd_sc_hd__nor2b_1 \u_dac_dsm/_609_  (.A(\u_dac_dsm/_325_ ),
    .B_N(\u_dac_dsm/_326_ ),
    .Y(\u_dac_dsm/_327_ ));
 sky130_fd_sc_hd__xnor2_1 \u_dac_dsm/_610_  (.A(\u_dac_dsm/_324_ ),
    .B(\u_dac_dsm/_327_ ),
    .Y(\u_dac_dsm/_328_ ));
 sky130_fd_sc_hd__nor2_1 \u_dac_dsm/_611_  (.A(\u_dac_dsm/net12 ),
    .B(\u_dac_dsm/x_in_r[7] ),
    .Y(\u_dac_dsm/_329_ ));
 sky130_fd_sc_hd__lpflow_inputiso1p_1 \u_dac_dsm/_612_  (.A(\u_dac_dsm/_086_ ),
    .SLEEP(\u_dac_dsm/_088_ ),
    .X(\u_dac_dsm/_089_ ));
 sky130_fd_sc_hd__a21oi_1 \u_dac_dsm/_613_  (.A1(\u_dac_dsm/net12 ),
    .A2(\u_dac_dsm/_328_ ),
    .B1(\u_dac_dsm/_329_ ),
    .Y(\u_dac_dsm/_009_ ));
 sky130_fd_sc_hd__a21oi_1 \u_dac_dsm/_614_  (.A1(\u_dac_dsm/_321_ ),
    .A2(\u_dac_dsm/_326_ ),
    .B1(\u_dac_dsm/_325_ ),
    .Y(\u_dac_dsm/_330_ ));
 sky130_fd_sc_hd__nand2_1 \u_dac_dsm/_615_  (.A(dac_data[10]),
    .B(dac_data[9]),
    .Y(\u_dac_dsm/_331_ ));
 sky130_fd_sc_hd__xor2_1 \u_dac_dsm/_616_  (.A(dac_data[10]),
    .B(dac_data[9]),
    .X(\u_dac_dsm/_332_ ));
 sky130_fd_sc_hd__o21ai_0 \u_dac_dsm/_617_  (.A1(\u_dac_dsm/_318_ ),
    .A2(\u_dac_dsm/_330_ ),
    .B1(\u_dac_dsm/_332_ ),
    .Y(\u_dac_dsm/_333_ ));
 sky130_fd_sc_hd__or3_1 \u_dac_dsm/_618_  (.A(\u_dac_dsm/_318_ ),
    .B(\u_dac_dsm/_330_ ),
    .C(\u_dac_dsm/_332_ ),
    .X(\u_dac_dsm/_334_ ));
 sky130_fd_sc_hd__nand3_1 \u_dac_dsm/_619_  (.A(\u_dac_dsm/net12 ),
    .B(\u_dac_dsm/_333_ ),
    .C(\u_dac_dsm/_334_ ),
    .Y(\u_dac_dsm/_335_ ));
 sky130_fd_sc_hd__o21ai_0 \u_dac_dsm/_620_  (.A1(\u_dac_dsm/net12 ),
    .A2(\u_dac_dsm/_064_ ),
    .B1(\u_dac_dsm/_335_ ),
    .Y(\u_dac_dsm/_008_ ));
 sky130_fd_sc_hd__nand2_1 \u_dac_dsm/_621_  (.A(\u_dac_dsm/_331_ ),
    .B(\u_dac_dsm/_333_ ),
    .Y(\u_dac_dsm/_336_ ));
 sky130_fd_sc_hd__nand2_1 \u_dac_dsm/_622_  (.A(dac_data[10]),
    .B(dac_data[11]),
    .Y(\u_dac_dsm/_337_ ));
 sky130_fd_sc_hd__nand2_1 \u_dac_dsm/_623_  (.A(\u_dac_dsm/_086_ ),
    .B(\u_dac_dsm/_088_ ),
    .Y(\u_dac_dsm/_090_ ));
 sky130_fd_sc_hd__xor2_1 \u_dac_dsm/_624_  (.A(dac_data[10]),
    .B(dac_data[11]),
    .X(\u_dac_dsm/_338_ ));
 sky130_fd_sc_hd__xnor2_1 \u_dac_dsm/_625_  (.A(\u_dac_dsm/_336_ ),
    .B(\u_dac_dsm/_338_ ),
    .Y(\u_dac_dsm/_339_ ));
 sky130_fd_sc_hd__nor2_1 \u_dac_dsm/_626_  (.A(\u_dac_dsm/net12 ),
    .B(\u_dac_dsm/x_in_r[9] ),
    .Y(\u_dac_dsm/_340_ ));
 sky130_fd_sc_hd__a21oi_1 \u_dac_dsm/_627_  (.A1(\u_dac_dsm/net12 ),
    .A2(\u_dac_dsm/_339_ ),
    .B1(\u_dac_dsm/_340_ ),
    .Y(\u_dac_dsm/_007_ ));
 sky130_fd_sc_hd__nand2b_1 \u_dac_dsm/_628_  (.A_N(\u_dac_dsm/_333_ ),
    .B(\u_dac_dsm/_338_ ),
    .Y(\u_dac_dsm/_341_ ));
 sky130_fd_sc_hd__xnor2_1 \u_dac_dsm/_629_  (.A(dac_data[12]),
    .B(dac_data[11]),
    .Y(\u_dac_dsm/_342_ ));
 sky130_fd_sc_hd__a31oi_1 \u_dac_dsm/_630_  (.A1(\u_dac_dsm/_331_ ),
    .A2(\u_dac_dsm/_337_ ),
    .A3(\u_dac_dsm/_341_ ),
    .B1(\u_dac_dsm/_342_ ),
    .Y(\u_dac_dsm/_343_ ));
 sky130_fd_sc_hd__nand4_1 \u_dac_dsm/_631_  (.A(\u_dac_dsm/_331_ ),
    .B(\u_dac_dsm/_337_ ),
    .C(\u_dac_dsm/_341_ ),
    .D(\u_dac_dsm/_342_ ),
    .Y(\u_dac_dsm/_344_ ));
 sky130_fd_sc_hd__nand2_1 \u_dac_dsm/_632_  (.A(\u_dac_dsm/net12 ),
    .B(\u_dac_dsm/_344_ ),
    .Y(\u_dac_dsm/_345_ ));
 sky130_fd_sc_hd__o22ai_1 \u_dac_dsm/_633_  (.A1(\u_dac_dsm/net12 ),
    .A2(\u_dac_dsm/_065_ ),
    .B1(\u_dac_dsm/_343_ ),
    .B2(\u_dac_dsm/_345_ ),
    .Y(\u_dac_dsm/_006_ ));
 sky130_fd_sc_hd__nand2_1 \u_dac_dsm/_634_  (.A(\u_dac_dsm/_089_ ),
    .B(\u_dac_dsm/_090_ ),
    .Y(\u_dac_dsm/_091_ ));
 sky130_fd_sc_hd__a21oi_1 \u_dac_dsm/_635_  (.A1(dac_data[12]),
    .A2(dac_data[11]),
    .B1(\u_dac_dsm/_343_ ),
    .Y(\u_dac_dsm/_346_ ));
 sky130_fd_sc_hd__nor2_1 \u_dac_dsm/_636_  (.A(dac_data[13]),
    .B(dac_data[12]),
    .Y(\u_dac_dsm/_347_ ));
 sky130_fd_sc_hd__nand2_1 \u_dac_dsm/_637_  (.A(dac_data[13]),
    .B(dac_data[12]),
    .Y(\u_dac_dsm/_348_ ));
 sky130_fd_sc_hd__nand2b_1 \u_dac_dsm/_638_  (.A_N(\u_dac_dsm/_347_ ),
    .B(\u_dac_dsm/_348_ ),
    .Y(\u_dac_dsm/_349_ ));
 sky130_fd_sc_hd__xnor2_1 \u_dac_dsm/_639_  (.A(\u_dac_dsm/_346_ ),
    .B(\u_dac_dsm/_349_ ),
    .Y(\u_dac_dsm/_350_ ));
 sky130_fd_sc_hd__nor2_1 \u_dac_dsm/_640_  (.A(\u_dac_dsm/net12 ),
    .B(\u_dac_dsm/x_in_r[11] ),
    .Y(\u_dac_dsm/_351_ ));
 sky130_fd_sc_hd__a21oi_1 \u_dac_dsm/_641_  (.A1(\u_dac_dsm/net12 ),
    .A2(\u_dac_dsm/_350_ ),
    .B1(\u_dac_dsm/_351_ ),
    .Y(\u_dac_dsm/_005_ ));
 sky130_fd_sc_hd__and2_0 \u_dac_dsm/_642_  (.A(dac_data[13]),
    .B(dac_data[14]),
    .X(\u_dac_dsm/_352_ ));
 sky130_fd_sc_hd__nor2_1 \u_dac_dsm/_643_  (.A(dac_data[13]),
    .B(dac_data[14]),
    .Y(\u_dac_dsm/_353_ ));
 sky130_fd_sc_hd__nor2_1 \u_dac_dsm/_644_  (.A(\u_dac_dsm/_352_ ),
    .B(\u_dac_dsm/_353_ ),
    .Y(\u_dac_dsm/_354_ ));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 \u_dac_dsm/_645_  (.A(\u_dac_dsm/e1[11] ),
    .SLEEP(\u_dac_dsm/e2[12] ),
    .X(\u_dac_dsm/_092_ ));
 sky130_fd_sc_hd__a21oi_1 \u_dac_dsm/_646_  (.A1(\u_dac_dsm/_346_ ),
    .A2(\u_dac_dsm/_348_ ),
    .B1(\u_dac_dsm/_347_ ),
    .Y(\u_dac_dsm/_355_ ));
 sky130_fd_sc_hd__xnor2_1 \u_dac_dsm/_647_  (.A(\u_dac_dsm/_354_ ),
    .B(\u_dac_dsm/_355_ ),
    .Y(\u_dac_dsm/_356_ ));
 sky130_fd_sc_hd__nor2_1 \u_dac_dsm/_648_  (.A(\u_dac_dsm/net12 ),
    .B(\u_dac_dsm/x_in_r[12] ),
    .Y(\u_dac_dsm/_357_ ));
 sky130_fd_sc_hd__a21oi_1 \u_dac_dsm/_649_  (.A1(\u_dac_dsm/net12 ),
    .A2(\u_dac_dsm/_356_ ),
    .B1(\u_dac_dsm/_357_ ),
    .Y(\u_dac_dsm/_004_ ));
 sky130_fd_sc_hd__a21o_1 \u_dac_dsm/_650_  (.A1(\u_dac_dsm/_354_ ),
    .A2(\u_dac_dsm/_355_ ),
    .B1(\u_dac_dsm/_352_ ),
    .X(\u_dac_dsm/_358_ ));
 sky130_fd_sc_hd__nand2_1 \u_dac_dsm/_651_  (.A(\u_dac_dsm/_070_ ),
    .B(dac_data[14]),
    .Y(\u_dac_dsm/_359_ ));
 sky130_fd_sc_hd__xnor2_1 \u_dac_dsm/_652_  (.A(dac_data[15]),
    .B(dac_data[14]),
    .Y(\u_dac_dsm/_360_ ));
 sky130_fd_sc_hd__xnor2_1 \u_dac_dsm/_653_  (.A(\u_dac_dsm/_358_ ),
    .B(\u_dac_dsm/_360_ ),
    .Y(\u_dac_dsm/_361_ ));
 sky130_fd_sc_hd__nor2_1 \u_dac_dsm/_654_  (.A(\u_dac_dsm/net12 ),
    .B(\u_dac_dsm/x_in_r[13] ),
    .Y(\u_dac_dsm/_362_ ));
 sky130_fd_sc_hd__a21oi_1 \u_dac_dsm/_655_  (.A1(\u_dac_dsm/net12 ),
    .A2(\u_dac_dsm/_361_ ),
    .B1(\u_dac_dsm/_362_ ),
    .Y(\u_dac_dsm/_003_ ));
 sky130_fd_sc_hd__nand2b_1 \u_dac_dsm/_656_  (.A_N(\u_dac_dsm/e1[11] ),
    .B(\u_dac_dsm/e2[12] ),
    .Y(\u_dac_dsm/_093_ ));
 sky130_fd_sc_hd__nor2_1 \u_dac_dsm/_657_  (.A(\u_dac_dsm/net12 ),
    .B(\u_dac_dsm/x_in_r[14] ),
    .Y(\u_dac_dsm/_363_ ));
 sky130_fd_sc_hd__o21ai_0 \u_dac_dsm/_658_  (.A1(\u_dac_dsm/_070_ ),
    .A2(dac_data[14]),
    .B1(\u_dac_dsm/_358_ ),
    .Y(\u_dac_dsm/_364_ ));
 sky130_fd_sc_hd__a31oi_1 \u_dac_dsm/_659_  (.A1(\u_dac_dsm/net12 ),
    .A2(\u_dac_dsm/_359_ ),
    .A3(\u_dac_dsm/_364_ ),
    .B1(\u_dac_dsm/_363_ ),
    .Y(\u_dac_dsm/_002_ ));
 sky130_fd_sc_hd__nand2_1 \u_dac_dsm/_660_  (.A(\u_dac_dsm/net12 ),
    .B(\u_dac_dsm/_070_ ),
    .Y(\u_dac_dsm/_365_ ));
 sky130_fd_sc_hd__o21ai_0 \u_dac_dsm/_661_  (.A1(\u_dac_dsm/net11 ),
    .A2(\u_dac_dsm/_068_ ),
    .B1(\u_dac_dsm/_365_ ),
    .Y(\u_dac_dsm/_001_ ));
 sky130_fd_sc_hd__o21ai_0 \u_dac_dsm/_662_  (.A1(\u_dac_dsm/net11 ),
    .A2(\u_dac_dsm/_058_ ),
    .B1(\u_dac_dsm/_365_ ),
    .Y(\u_dac_dsm/_000_ ));
 sky130_fd_sc_hd__o21ai_0 \u_dac_dsm/_663_  (.A1(\u_dac_dsm/x_in_r[12] ),
    .A2(\u_dac_dsm/_092_ ),
    .B1(\u_dac_dsm/_093_ ),
    .Y(\u_dac_dsm/_094_ ));
 sky130_fd_sc_hd__o21a_1 \u_dac_dsm/_664_  (.A1(\u_dac_dsm/x_in_r[13] ),
    .A2(\u_dac_dsm/_085_ ),
    .B1(\u_dac_dsm/_086_ ),
    .X(\u_dac_dsm/_095_ ));
 sky130_fd_sc_hd__a21oi_1 \u_dac_dsm/_665_  (.A1(\u_dac_dsm/x_in_r[13] ),
    .A2(\u_dac_dsm/_084_ ),
    .B1(\u_dac_dsm/_095_ ),
    .Y(\u_dac_dsm/_096_ ));
 sky130_fd_sc_hd__clkinv_1 \u_dac_dsm/_666_  (.A(\u_dac_dsm/e2[16] ),
    .Y(\u_dac_dsm/_062_ ));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 \u_dac_dsm/_667_  (.A(\u_dac_dsm/e1[10] ),
    .SLEEP(\u_dac_dsm/e2[11] ),
    .X(\u_dac_dsm/_097_ ));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 \u_dac_dsm/_668_  (.A(\u_dac_dsm/e2[11] ),
    .SLEEP(\u_dac_dsm/e1[10] ),
    .X(\u_dac_dsm/_098_ ));
 sky130_fd_sc_hd__nor2_1 \u_dac_dsm/_669_  (.A(\u_dac_dsm/x_in_r[11] ),
    .B(\u_dac_dsm/_097_ ),
    .Y(\u_dac_dsm/_099_ ));
 sky130_fd_sc_hd__nor2_1 \u_dac_dsm/_670_  (.A(\u_dac_dsm/_098_ ),
    .B(\u_dac_dsm/_099_ ),
    .Y(\u_dac_dsm/_100_ ));
 sky130_fd_sc_hd__o21ai_0 \u_dac_dsm/_671_  (.A1(\u_dac_dsm/x_in_r[12] ),
    .A2(\u_dac_dsm/_093_ ),
    .B1(\u_dac_dsm/_094_ ),
    .Y(\u_dac_dsm/_101_ ));
 sky130_fd_sc_hd__a21bo_1 \u_dac_dsm/_672_  (.A1(\u_dac_dsm/x_in_r[12] ),
    .A2(\u_dac_dsm/_092_ ),
    .B1_N(\u_dac_dsm/_101_ ),
    .X(\u_dac_dsm/_102_ ));
 sky130_fd_sc_hd__nor2_1 \u_dac_dsm/_673_  (.A(\u_dac_dsm/e2[10] ),
    .B(\u_dac_dsm/_066_ ),
    .Y(\u_dac_dsm/_103_ ));
 sky130_fd_sc_hd__nand2_1 \u_dac_dsm/_674_  (.A(\u_dac_dsm/e2[10] ),
    .B(\u_dac_dsm/_066_ ),
    .Y(\u_dac_dsm/_104_ ));
 sky130_fd_sc_hd__o21ai_0 \u_dac_dsm/_675_  (.A1(\u_dac_dsm/x_in_r[10] ),
    .A2(\u_dac_dsm/_103_ ),
    .B1(\u_dac_dsm/_104_ ),
    .Y(\u_dac_dsm/_105_ ));
 sky130_fd_sc_hd__or3_1 \u_dac_dsm/_676_  (.A(\u_dac_dsm/x_in_r[11] ),
    .B(\u_dac_dsm/_097_ ),
    .C(\u_dac_dsm/_098_ ),
    .X(\u_dac_dsm/_106_ ));
 sky130_fd_sc_hd__clkinv_1 \u_dac_dsm/_677_  (.A(\u_dac_dsm/x_in_r[2] ),
    .Y(\u_dac_dsm/_063_ ));
 sky130_fd_sc_hd__o21ai_0 \u_dac_dsm/_678_  (.A1(\u_dac_dsm/_097_ ),
    .A2(\u_dac_dsm/_098_ ),
    .B1(\u_dac_dsm/x_in_r[11] ),
    .Y(\u_dac_dsm/_107_ ));
 sky130_fd_sc_hd__nand3_1 \u_dac_dsm/_679_  (.A(\u_dac_dsm/_105_ ),
    .B(\u_dac_dsm/_106_ ),
    .C(\u_dac_dsm/_107_ ),
    .Y(\u_dac_dsm/_108_ ));
 sky130_fd_sc_hd__a21o_1 \u_dac_dsm/_680_  (.A1(\u_dac_dsm/_106_ ),
    .A2(\u_dac_dsm/_107_ ),
    .B1(\u_dac_dsm/_105_ ),
    .X(\u_dac_dsm/_109_ ));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 \u_dac_dsm/_681_  (.A(\u_dac_dsm/e1[8] ),
    .SLEEP(\u_dac_dsm/e2[9] ),
    .X(\u_dac_dsm/_110_ ));
 sky130_fd_sc_hd__nand2b_1 \u_dac_dsm/_682_  (.A_N(\u_dac_dsm/e1[8] ),
    .B(\u_dac_dsm/e2[9] ),
    .Y(\u_dac_dsm/_111_ ));
 sky130_fd_sc_hd__o21ai_0 \u_dac_dsm/_683_  (.A1(\u_dac_dsm/x_in_r[9] ),
    .A2(\u_dac_dsm/_110_ ),
    .B1(\u_dac_dsm/_111_ ),
    .Y(\u_dac_dsm/_112_ ));
 sky130_fd_sc_hd__o21a_1 \u_dac_dsm/_684_  (.A1(\u_dac_dsm/x_in_r[10] ),
    .A2(\u_dac_dsm/_104_ ),
    .B1(\u_dac_dsm/_105_ ),
    .X(\u_dac_dsm/_113_ ));
 sky130_fd_sc_hd__a21oi_1 \u_dac_dsm/_685_  (.A1(\u_dac_dsm/x_in_r[10] ),
    .A2(\u_dac_dsm/_103_ ),
    .B1(\u_dac_dsm/_113_ ),
    .Y(\u_dac_dsm/_114_ ));
 sky130_fd_sc_hd__nor2_1 \u_dac_dsm/_686_  (.A(\u_dac_dsm/_112_ ),
    .B(\u_dac_dsm/_114_ ),
    .Y(\u_dac_dsm/_115_ ));
 sky130_fd_sc_hd__nand2_1 \u_dac_dsm/_687_  (.A(\u_dac_dsm/_108_ ),
    .B(\u_dac_dsm/_115_ ),
    .Y(\u_dac_dsm/_116_ ));
 sky130_fd_sc_hd__clkinv_1 \u_dac_dsm/_688_  (.A(\u_dac_dsm/x_in_r[8] ),
    .Y(\u_dac_dsm/_064_ ));
 sky130_fd_sc_hd__nand2_1 \u_dac_dsm/_689_  (.A(\u_dac_dsm/_109_ ),
    .B(\u_dac_dsm/_116_ ),
    .Y(\u_dac_dsm/_117_ ));
 sky130_fd_sc_hd__maj3_1 \u_dac_dsm/_690_  (.A(\u_dac_dsm/_100_ ),
    .B(\u_dac_dsm/_102_ ),
    .C(\u_dac_dsm/_117_ ),
    .X(\u_dac_dsm/_118_ ));
 sky130_fd_sc_hd__clkinv_1 \u_dac_dsm/_691_  (.A(\u_dac_dsm/_118_ ),
    .Y(\u_dac_dsm/_119_ ));
 sky130_fd_sc_hd__maj3_1 \u_dac_dsm/_692_  (.A(\u_dac_dsm/_094_ ),
    .B(\u_dac_dsm/_096_ ),
    .C(\u_dac_dsm/_119_ ),
    .X(\u_dac_dsm/_120_ ));
 sky130_fd_sc_hd__o21ai_0 \u_dac_dsm/_693_  (.A1(\u_dac_dsm/_091_ ),
    .A2(\u_dac_dsm/_120_ ),
    .B1(\u_dac_dsm/_089_ ),
    .Y(\u_dac_dsm/_121_ ));
 sky130_fd_sc_hd__xnor2_1 \u_dac_dsm/_694_  (.A(\u_dac_dsm/_081_ ),
    .B(\u_dac_dsm/_083_ ),
    .Y(\u_dac_dsm/_122_ ));
 sky130_fd_sc_hd__maj3_1 \u_dac_dsm/_695_  (.A(\u_dac_dsm/_081_ ),
    .B(\u_dac_dsm/_083_ ),
    .C(\u_dac_dsm/_121_ ),
    .X(\u_dac_dsm/_123_ ));
 sky130_fd_sc_hd__xor2_1 \u_dac_dsm/_696_  (.A(\u_dac_dsm/_078_ ),
    .B(\u_dac_dsm/_123_ ),
    .X(\u_dac_dsm/_124_ ));
 sky130_fd_sc_hd__xnor2_1 \u_dac_dsm/_697_  (.A(\u_dac_dsm/_121_ ),
    .B(\u_dac_dsm/_122_ ),
    .Y(\u_dac_dsm/_125_ ));
 sky130_fd_sc_hd__xnor2_1 \u_dac_dsm/_698_  (.A(\u_dac_dsm/_091_ ),
    .B(\u_dac_dsm/_120_ ),
    .Y(\u_dac_dsm/_126_ ));
 sky130_fd_sc_hd__clkinv_1 \u_dac_dsm/_699_  (.A(\u_dac_dsm/x_in_r[10] ),
    .Y(\u_dac_dsm/_065_ ));
 sky130_fd_sc_hd__xor3_1 \u_dac_dsm/_700_  (.A(\u_dac_dsm/_100_ ),
    .B(\u_dac_dsm/_102_ ),
    .C(\u_dac_dsm/_117_ ),
    .X(\u_dac_dsm/_127_ ));
 sky130_fd_sc_hd__and2_0 \u_dac_dsm/_701_  (.A(\u_dac_dsm/_108_ ),
    .B(\u_dac_dsm/_109_ ),
    .X(\u_dac_dsm/_128_ ));
 sky130_fd_sc_hd__maj3_1 \u_dac_dsm/_702_  (.A(\u_dac_dsm/_061_ ),
    .B(\u_dac_dsm/x_in_r[8] ),
    .C(\u_dac_dsm/e1[7] ),
    .X(\u_dac_dsm/_129_ ));
 sky130_fd_sc_hd__o21ai_0 \u_dac_dsm/_703_  (.A1(\u_dac_dsm/x_in_r[9] ),
    .A2(\u_dac_dsm/_111_ ),
    .B1(\u_dac_dsm/_112_ ),
    .Y(\u_dac_dsm/_130_ ));
 sky130_fd_sc_hd__a21bo_1 \u_dac_dsm/_704_  (.A1(\u_dac_dsm/x_in_r[9] ),
    .A2(\u_dac_dsm/_110_ ),
    .B1_N(\u_dac_dsm/_130_ ),
    .X(\u_dac_dsm/_131_ ));
 sky130_fd_sc_hd__nand2_1 \u_dac_dsm/_705_  (.A(\u_dac_dsm/_129_ ),
    .B(\u_dac_dsm/_131_ ),
    .Y(\u_dac_dsm/_132_ ));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 \u_dac_dsm/_706_  (.A(\u_dac_dsm/e1[6] ),
    .SLEEP(\u_dac_dsm/e2[7] ),
    .X(\u_dac_dsm/_133_ ));
 sky130_fd_sc_hd__nand2b_1 \u_dac_dsm/_707_  (.A_N(\u_dac_dsm/e1[6] ),
    .B(\u_dac_dsm/e2[7] ),
    .Y(\u_dac_dsm/_134_ ));
 sky130_fd_sc_hd__o21ai_0 \u_dac_dsm/_708_  (.A1(\u_dac_dsm/x_in_r[7] ),
    .A2(\u_dac_dsm/_133_ ),
    .B1(\u_dac_dsm/_134_ ),
    .Y(\u_dac_dsm/_135_ ));
 sky130_fd_sc_hd__xnor2_1 \u_dac_dsm/_709_  (.A(\u_dac_dsm/e2[8] ),
    .B(\u_dac_dsm/e1[7] ),
    .Y(\u_dac_dsm/_136_ ));
 sky130_fd_sc_hd__clkinv_1 \u_dac_dsm/_710_  (.A(\u_dac_dsm/e1[9] ),
    .Y(\u_dac_dsm/_066_ ));
 sky130_fd_sc_hd__xnor2_1 \u_dac_dsm/_711_  (.A(\u_dac_dsm/_064_ ),
    .B(\u_dac_dsm/_136_ ),
    .Y(\u_dac_dsm/_137_ ));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 \u_dac_dsm/_712_  (.A(\u_dac_dsm/_137_ ),
    .SLEEP(\u_dac_dsm/_135_ ),
    .X(\u_dac_dsm/_138_ ));
 sky130_fd_sc_hd__xor2_1 \u_dac_dsm/_713_  (.A(\u_dac_dsm/_135_ ),
    .B(\u_dac_dsm/_137_ ),
    .X(\u_dac_dsm/_139_ ));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 \u_dac_dsm/_714_  (.A(\u_dac_dsm/e1[5] ),
    .SLEEP(\u_dac_dsm/e2[6] ),
    .X(\u_dac_dsm/_140_ ));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 \u_dac_dsm/_715_  (.A(\u_dac_dsm/e2[6] ),
    .SLEEP(\u_dac_dsm/e1[5] ),
    .X(\u_dac_dsm/_141_ ));
 sky130_fd_sc_hd__nor2_1 \u_dac_dsm/_716_  (.A(\u_dac_dsm/x_in_r[6] ),
    .B(\u_dac_dsm/_140_ ),
    .Y(\u_dac_dsm/_142_ ));
 sky130_fd_sc_hd__nor2_1 \u_dac_dsm/_717_  (.A(\u_dac_dsm/_141_ ),
    .B(\u_dac_dsm/_142_ ),
    .Y(\u_dac_dsm/_143_ ));
 sky130_fd_sc_hd__nand2_1 \u_dac_dsm/_718_  (.A(\u_dac_dsm/x_in_r[7] ),
    .B(\u_dac_dsm/_133_ ),
    .Y(\u_dac_dsm/_144_ ));
 sky130_fd_sc_hd__o21ai_0 \u_dac_dsm/_719_  (.A1(\u_dac_dsm/x_in_r[7] ),
    .A2(\u_dac_dsm/_134_ ),
    .B1(\u_dac_dsm/_135_ ),
    .Y(\u_dac_dsm/_145_ ));
 sky130_fd_sc_hd__nand2_1 \u_dac_dsm/_720_  (.A(\u_dac_dsm/_144_ ),
    .B(\u_dac_dsm/_145_ ),
    .Y(\u_dac_dsm/_146_ ));
 sky130_fd_sc_hd__clkinv_1 \u_dac_dsm/_721_  (.A(\u_dac_dsm/e1[12] ),
    .Y(\u_dac_dsm/_067_ ));
 sky130_fd_sc_hd__nand2_1 \u_dac_dsm/_722_  (.A(\u_dac_dsm/_143_ ),
    .B(\u_dac_dsm/_146_ ),
    .Y(\u_dac_dsm/_147_ ));
 sky130_fd_sc_hd__nor2_1 \u_dac_dsm/_723_  (.A(\u_dac_dsm/_143_ ),
    .B(\u_dac_dsm/_146_ ),
    .Y(\u_dac_dsm/_148_ ));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 \u_dac_dsm/_724_  (.A(\u_dac_dsm/e1[4] ),
    .SLEEP(\u_dac_dsm/e2[5] ),
    .X(\u_dac_dsm/_149_ ));
 sky130_fd_sc_hd__nand2b_1 \u_dac_dsm/_725_  (.A_N(\u_dac_dsm/e1[4] ),
    .B(\u_dac_dsm/e2[5] ),
    .Y(\u_dac_dsm/_150_ ));
 sky130_fd_sc_hd__o21ai_0 \u_dac_dsm/_726_  (.A1(\u_dac_dsm/x_in_r[5] ),
    .A2(\u_dac_dsm/_149_ ),
    .B1(\u_dac_dsm/_150_ ),
    .Y(\u_dac_dsm/_151_ ));
 sky130_fd_sc_hd__o21ai_0 \u_dac_dsm/_727_  (.A1(\u_dac_dsm/_140_ ),
    .A2(\u_dac_dsm/_141_ ),
    .B1(\u_dac_dsm/x_in_r[6] ),
    .Y(\u_dac_dsm/_152_ ));
 sky130_fd_sc_hd__o21a_1 \u_dac_dsm/_728_  (.A1(\u_dac_dsm/_141_ ),
    .A2(\u_dac_dsm/_143_ ),
    .B1(\u_dac_dsm/_152_ ),
    .X(\u_dac_dsm/_153_ ));
 sky130_fd_sc_hd__xnor2_1 \u_dac_dsm/_729_  (.A(\u_dac_dsm/_151_ ),
    .B(\u_dac_dsm/_153_ ),
    .Y(\u_dac_dsm/_154_ ));
 sky130_fd_sc_hd__maj3_1 \u_dac_dsm/_730_  (.A(\u_dac_dsm/_060_ ),
    .B(\u_dac_dsm/x_in_r[4] ),
    .C(\u_dac_dsm/e1[3] ),
    .X(\u_dac_dsm/_155_ ));
 sky130_fd_sc_hd__o21ai_0 \u_dac_dsm/_731_  (.A1(\u_dac_dsm/x_in_r[5] ),
    .A2(\u_dac_dsm/_150_ ),
    .B1(\u_dac_dsm/_151_ ),
    .Y(\u_dac_dsm/_156_ ));
 sky130_fd_sc_hd__dfrtp_1 \u_dac_dsm/_732_  (.CLK(clknet_5_27__leaf_clk),
    .D(\u_dac_dsm/_054_ ),
    .RESET_B(net250),
    .Q(\u_dac_dsm/e2[0] ));
 sky130_fd_sc_hd__dfrtp_1 \u_dac_dsm/_733_  (.CLK(clknet_5_30__leaf_clk),
    .D(\u_dac_dsm/_053_ ),
    .RESET_B(net250),
    .Q(\u_dac_dsm/e2[1] ));
 sky130_fd_sc_hd__dfrtp_1 \u_dac_dsm/_734_  (.CLK(clknet_5_27__leaf_clk),
    .D(\u_dac_dsm/_052_ ),
    .RESET_B(net250),
    .Q(\u_dac_dsm/e2[2] ));
 sky130_fd_sc_hd__dfrtp_1 \u_dac_dsm/_735_  (.CLK(clknet_5_25__leaf_clk),
    .D(\u_dac_dsm/_051_ ),
    .RESET_B(net250),
    .Q(\u_dac_dsm/e2[3] ));
 sky130_fd_sc_hd__dfrtp_1 \u_dac_dsm/_736_  (.CLK(clknet_5_28__leaf_clk),
    .D(\u_dac_dsm/_050_ ),
    .RESET_B(net250),
    .Q(\u_dac_dsm/e2[4] ));
 sky130_fd_sc_hd__dfrtp_1 \u_dac_dsm/_737_  (.CLK(clknet_5_28__leaf_clk),
    .D(\u_dac_dsm/_049_ ),
    .RESET_B(net251),
    .Q(\u_dac_dsm/e2[5] ));
 sky130_fd_sc_hd__dfrtp_1 \u_dac_dsm/_738_  (.CLK(clknet_5_28__leaf_clk),
    .D(\u_dac_dsm/_048_ ),
    .RESET_B(net250),
    .Q(\u_dac_dsm/e2[6] ));
 sky130_fd_sc_hd__dfrtp_1 \u_dac_dsm/_739_  (.CLK(clknet_5_29__leaf_clk),
    .D(\u_dac_dsm/_047_ ),
    .RESET_B(net250),
    .Q(\u_dac_dsm/e2[7] ));
 sky130_fd_sc_hd__dfrtp_1 \u_dac_dsm/_740_  (.CLK(clknet_5_30__leaf_clk),
    .D(\u_dac_dsm/_046_ ),
    .RESET_B(net250),
    .Q(\u_dac_dsm/e2[8] ));
 sky130_fd_sc_hd__dfrtp_1 \u_dac_dsm/_741_  (.CLK(clknet_5_31__leaf_clk),
    .D(\u_dac_dsm/_045_ ),
    .RESET_B(net250),
    .Q(\u_dac_dsm/e2[9] ));
 sky130_fd_sc_hd__dfrtp_1 \u_dac_dsm/_742_  (.CLK(clknet_5_31__leaf_clk),
    .D(\u_dac_dsm/_044_ ),
    .RESET_B(net250),
    .Q(\u_dac_dsm/e2[10] ));
 sky130_fd_sc_hd__dfrtp_1 \u_dac_dsm/_743_  (.CLK(clknet_5_31__leaf_clk),
    .D(\u_dac_dsm/_043_ ),
    .RESET_B(net250),
    .Q(\u_dac_dsm/e2[11] ));
 sky130_fd_sc_hd__dfrtp_1 \u_dac_dsm/_744_  (.CLK(clknet_5_29__leaf_clk),
    .D(\u_dac_dsm/_042_ ),
    .RESET_B(net250),
    .Q(\u_dac_dsm/e2[12] ));
 sky130_fd_sc_hd__dfrtp_1 \u_dac_dsm/_745_  (.CLK(clknet_5_29__leaf_clk),
    .D(\u_dac_dsm/_041_ ),
    .RESET_B(net250),
    .Q(\u_dac_dsm/e2[13] ));
 sky130_fd_sc_hd__dfrtp_1 \u_dac_dsm/_746_  (.CLK(clknet_5_23__leaf_clk),
    .D(\u_dac_dsm/_040_ ),
    .RESET_B(net250),
    .Q(\u_dac_dsm/e2[14] ));
 sky130_fd_sc_hd__dfrtp_1 \u_dac_dsm/_747_  (.CLK(clknet_5_23__leaf_clk),
    .D(\u_dac_dsm/_039_ ),
    .RESET_B(net250),
    .Q(\u_dac_dsm/e2[15] ));
 sky130_fd_sc_hd__dfrtp_1 \u_dac_dsm/_748_  (.CLK(clknet_5_23__leaf_clk),
    .D(\u_dac_dsm/_038_ ),
    .RESET_B(net251),
    .Q(\u_dac_dsm/e2[16] ));
 sky130_fd_sc_hd__dfrtp_1 \u_dac_dsm/_749_  (.CLK(clknet_5_21__leaf_clk),
    .D(\u_dac_dsm/_037_ ),
    .RESET_B(net251),
    .Q(\u_dac_dsm/e2[17] ));
 sky130_fd_sc_hd__dfrtp_1 \u_dac_dsm/_750_  (.CLK(clknet_5_21__leaf_clk),
    .D(\u_dac_dsm/_036_ ),
    .RESET_B(net251),
    .Q(\u_dac_dsm/e2[18] ));
 sky130_fd_sc_hd__dfrtp_1 \u_dac_dsm/_751_  (.CLK(clknet_5_21__leaf_clk),
    .D(\u_dac_dsm/_057_ ),
    .RESET_B(net251),
    .Q(\u_dac_dsm/e2[19] ));
 sky130_fd_sc_hd__dfrtp_1 \u_dac_dsm/_752_  (.CLK(clknet_5_27__leaf_clk),
    .D(\u_dac_dsm/_035_ ),
    .RESET_B(net250),
    .Q(\u_dac_dsm/e1[0] ));
 sky130_fd_sc_hd__dfrtp_1 \u_dac_dsm/_753_  (.CLK(clknet_5_27__leaf_clk),
    .D(\u_dac_dsm/_034_ ),
    .RESET_B(net250),
    .Q(\u_dac_dsm/e1[1] ));
 sky130_fd_sc_hd__dfrtp_1 \u_dac_dsm/_754_  (.CLK(clknet_5_30__leaf_clk),
    .D(\u_dac_dsm/_033_ ),
    .RESET_B(net250),
    .Q(\u_dac_dsm/e1[2] ));
 sky130_fd_sc_hd__dfrtp_1 \u_dac_dsm/_755_  (.CLK(clknet_5_28__leaf_clk),
    .D(\u_dac_dsm/_032_ ),
    .RESET_B(net250),
    .Q(\u_dac_dsm/e1[3] ));
 sky130_fd_sc_hd__dfrtp_1 \u_dac_dsm/_756_  (.CLK(clknet_5_28__leaf_clk),
    .D(\u_dac_dsm/_031_ ),
    .RESET_B(net250),
    .Q(\u_dac_dsm/e1[4] ));
 sky130_fd_sc_hd__dfrtp_1 \u_dac_dsm/_757_  (.CLK(clknet_5_22__leaf_clk),
    .D(\u_dac_dsm/_030_ ),
    .RESET_B(net251),
    .Q(\u_dac_dsm/e1[5] ));
 sky130_fd_sc_hd__dfrtp_1 \u_dac_dsm/_758_  (.CLK(clknet_5_23__leaf_clk),
    .D(\u_dac_dsm/_029_ ),
    .RESET_B(net250),
    .Q(\u_dac_dsm/e1[6] ));
 sky130_fd_sc_hd__dfrtp_1 \u_dac_dsm/_759_  (.CLK(clknet_5_30__leaf_clk),
    .D(\u_dac_dsm/_028_ ),
    .RESET_B(net250),
    .Q(\u_dac_dsm/e1[7] ));
 sky130_fd_sc_hd__dfrtp_1 \u_dac_dsm/_760_  (.CLK(clknet_5_31__leaf_clk),
    .D(\u_dac_dsm/_027_ ),
    .RESET_B(net250),
    .Q(\u_dac_dsm/e1[8] ));
 sky130_fd_sc_hd__dfrtp_1 \u_dac_dsm/_761_  (.CLK(clknet_5_29__leaf_clk),
    .D(\u_dac_dsm/_026_ ),
    .RESET_B(net250),
    .Q(\u_dac_dsm/e1[9] ));
 sky130_fd_sc_hd__dfrtp_1 \u_dac_dsm/_762_  (.CLK(clknet_5_31__leaf_clk),
    .D(\u_dac_dsm/_025_ ),
    .RESET_B(net250),
    .Q(\u_dac_dsm/e1[10] ));
 sky130_fd_sc_hd__dfrtp_1 \u_dac_dsm/_763_  (.CLK(clknet_5_29__leaf_clk),
    .D(\u_dac_dsm/_024_ ),
    .RESET_B(net250),
    .Q(\u_dac_dsm/e1[11] ));
 sky130_fd_sc_hd__dfrtp_1 \u_dac_dsm/_764_  (.CLK(clknet_5_29__leaf_clk),
    .D(\u_dac_dsm/_023_ ),
    .RESET_B(net250),
    .Q(\u_dac_dsm/e1[12] ));
 sky130_fd_sc_hd__dfrtp_1 \u_dac_dsm/_765_  (.CLK(clknet_5_29__leaf_clk),
    .D(\u_dac_dsm/_022_ ),
    .RESET_B(net250),
    .Q(\u_dac_dsm/e1[13] ));
 sky130_fd_sc_hd__dfrtp_1 \u_dac_dsm/_766_  (.CLK(clknet_5_23__leaf_clk),
    .D(\u_dac_dsm/_021_ ),
    .RESET_B(net250),
    .Q(\u_dac_dsm/e1[14] ));
 sky130_fd_sc_hd__dfrtp_1 \u_dac_dsm/_767_  (.CLK(clknet_5_23__leaf_clk),
    .D(\u_dac_dsm/_020_ ),
    .RESET_B(net251),
    .Q(\u_dac_dsm/e1[15] ));
 sky130_fd_sc_hd__dfrtp_1 \u_dac_dsm/_768_  (.CLK(clknet_5_21__leaf_clk),
    .D(\u_dac_dsm/_019_ ),
    .RESET_B(net251),
    .Q(\u_dac_dsm/e1[16] ));
 sky130_fd_sc_hd__dfrtp_1 \u_dac_dsm/_769_  (.CLK(clknet_5_21__leaf_clk),
    .D(\u_dac_dsm/_018_ ),
    .RESET_B(net251),
    .Q(\u_dac_dsm/e1[17] ));
 sky130_fd_sc_hd__dfrtp_1 \u_dac_dsm/_770_  (.CLK(clknet_5_21__leaf_clk),
    .D(\u_dac_dsm/_017_ ),
    .RESET_B(net251),
    .Q(\u_dac_dsm/e1[18] ));
 sky130_fd_sc_hd__dfrtp_1 \u_dac_dsm/_771_  (.CLK(clknet_5_21__leaf_clk),
    .D(\u_dac_dsm/_056_ ),
    .RESET_B(net251),
    .Q(\u_dac_dsm/e1[19] ));
 sky130_fd_sc_hd__dfrtp_1 \u_dac_dsm/_772_  (.CLK(clknet_5_27__leaf_clk),
    .D(\u_dac_dsm/_016_ ),
    .RESET_B(net250),
    .Q(\u_dac_dsm/x_in_r[0] ));
 sky130_fd_sc_hd__dfrtp_1 \u_dac_dsm/_773_  (.CLK(clknet_5_27__leaf_clk),
    .D(\u_dac_dsm/_015_ ),
    .RESET_B(net250),
    .Q(\u_dac_dsm/x_in_r[1] ));
 sky130_fd_sc_hd__dfrtp_1 \u_dac_dsm/_774_  (.CLK(clknet_5_27__leaf_clk),
    .D(\u_dac_dsm/_014_ ),
    .RESET_B(net250),
    .Q(\u_dac_dsm/x_in_r[2] ));
 sky130_fd_sc_hd__dfrtp_1 \u_dac_dsm/_775_  (.CLK(clknet_5_27__leaf_clk),
    .D(\u_dac_dsm/_013_ ),
    .RESET_B(net250),
    .Q(\u_dac_dsm/x_in_r[3] ));
 sky130_fd_sc_hd__dfrtp_1 \u_dac_dsm/_776_  (.CLK(clknet_5_25__leaf_clk),
    .D(\u_dac_dsm/_012_ ),
    .RESET_B(net250),
    .Q(\u_dac_dsm/x_in_r[4] ));
 sky130_fd_sc_hd__dfrtp_1 \u_dac_dsm/_777_  (.CLK(clknet_5_30__leaf_clk),
    .D(\u_dac_dsm/_011_ ),
    .RESET_B(net250),
    .Q(\u_dac_dsm/x_in_r[5] ));
 sky130_fd_sc_hd__dfrtp_1 \u_dac_dsm/_778_  (.CLK(clknet_5_30__leaf_clk),
    .D(\u_dac_dsm/_010_ ),
    .RESET_B(net250),
    .Q(\u_dac_dsm/x_in_r[6] ));
 sky130_fd_sc_hd__dfrtp_1 \u_dac_dsm/_779_  (.CLK(clknet_5_30__leaf_clk),
    .D(\u_dac_dsm/_009_ ),
    .RESET_B(net250),
    .Q(\u_dac_dsm/x_in_r[7] ));
 sky130_fd_sc_hd__dfrtp_1 \u_dac_dsm/_780_  (.CLK(clknet_5_30__leaf_clk),
    .D(\u_dac_dsm/_008_ ),
    .RESET_B(net250),
    .Q(\u_dac_dsm/x_in_r[8] ));
 sky130_fd_sc_hd__dfrtp_1 \u_dac_dsm/_781_  (.CLK(clknet_5_31__leaf_clk),
    .D(\u_dac_dsm/_007_ ),
    .RESET_B(net250),
    .Q(\u_dac_dsm/x_in_r[9] ));
 sky130_fd_sc_hd__dfrtp_1 \u_dac_dsm/_782_  (.CLK(clknet_5_31__leaf_clk),
    .D(\u_dac_dsm/_006_ ),
    .RESET_B(net250),
    .Q(\u_dac_dsm/x_in_r[10] ));
 sky130_fd_sc_hd__dfrtp_1 \u_dac_dsm/_783_  (.CLK(clknet_5_31__leaf_clk),
    .D(\u_dac_dsm/_005_ ),
    .RESET_B(net250),
    .Q(\u_dac_dsm/x_in_r[11] ));
 sky130_fd_sc_hd__dfrtp_1 \u_dac_dsm/_784_  (.CLK(clknet_5_31__leaf_clk),
    .D(\u_dac_dsm/_004_ ),
    .RESET_B(net250),
    .Q(\u_dac_dsm/x_in_r[12] ));
 sky130_fd_sc_hd__dfrtp_1 \u_dac_dsm/_785_  (.CLK(clknet_5_29__leaf_clk),
    .D(\u_dac_dsm/_003_ ),
    .RESET_B(net250),
    .Q(\u_dac_dsm/x_in_r[13] ));
 sky130_fd_sc_hd__dfrtp_1 \u_dac_dsm/_786_  (.CLK(clknet_5_31__leaf_clk),
    .D(\u_dac_dsm/_002_ ),
    .RESET_B(net250),
    .Q(\u_dac_dsm/x_in_r[14] ));
 sky130_fd_sc_hd__dfrtp_1 \u_dac_dsm/_787_  (.CLK(clknet_5_23__leaf_clk),
    .D(\u_dac_dsm/_001_ ),
    .RESET_B(net250),
    .Q(\u_dac_dsm/x_in_r[15] ));
 sky130_fd_sc_hd__dfrtp_1 \u_dac_dsm/_788_  (.CLK(clknet_5_23__leaf_clk),
    .D(\u_dac_dsm/_000_ ),
    .RESET_B(net251),
    .Q(\u_dac_dsm/x_in_r[16] ));
 sky130_fd_sc_hd__dfrtp_1 \u_dac_dsm/_789_  (.CLK(clknet_5_31__leaf_clk),
    .D(\u_dac_dsm/_055_ ),
    .RESET_B(net250),
    .Q(dac_bs));
 sky130_fd_sc_hd__clkdlybuf4s50_1 \u_dac_dsm/fanout11  (.A(\u_dac_dsm/net12 ),
    .X(\u_dac_dsm/net11 ));
 sky130_fd_sc_hd__clkdlybuf4s50_1 \u_dac_dsm/fanout12  (.A(dac_en),
    .X(\u_dac_dsm/net12 ));
endmodule
