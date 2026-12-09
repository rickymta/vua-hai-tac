package com.hurlant.crypto
{
   import com.hurlant.crypto.hash.HMAC;
   import com.hurlant.crypto.hash.IHash;
   import com.hurlant.crypto.hash.MD2;
   import com.hurlant.crypto.hash.MD5;
   import com.hurlant.crypto.hash.SHA1;
   import com.hurlant.crypto.hash.SHA224;
   import com.hurlant.crypto.hash.SHA256;
   import com.hurlant.crypto.prng.ARC4;
   import com.hurlant.crypto.rsa.RSAKey;
   import com.hurlant.crypto.symmetric.AESKey;
   import com.hurlant.crypto.symmetric.BlowFishKey;
   import com.hurlant.crypto.symmetric.CBCMode;
   import com.hurlant.crypto.symmetric.CFB8Mode;
   import com.hurlant.crypto.symmetric.CFBMode;
   import com.hurlant.crypto.symmetric.CTRMode;
   import com.hurlant.crypto.symmetric.DESKey;
   import com.hurlant.crypto.symmetric.ECBMode;
   import com.hurlant.crypto.symmetric.ICipher;
   import com.hurlant.crypto.symmetric.IMode;
   import com.hurlant.crypto.symmetric.IPad;
   import com.hurlant.crypto.symmetric.ISymmetricKey;
   import com.hurlant.crypto.symmetric.IVMode;
   import com.hurlant.crypto.symmetric.NullPad;
   import com.hurlant.crypto.symmetric.OFBMode;
   import com.hurlant.crypto.symmetric.PKCS5;
   import com.hurlant.crypto.symmetric.SimpleIVMode;
   import com.hurlant.crypto.symmetric.TripleDESKey;
   import com.hurlant.crypto.symmetric.XTeaKey;
   import com.hurlant.util.Base64;
   import com.hurlant.util.Hex;
   import flash.utils.ByteArray;
   
   public class Crypto
   {
      
      private var b64:Base64;
      
      public function Crypto()
      {
         super();
      }
      
      public static function encryptNumber(param1:Number) : String
      {
         var _loc8_:IVMode = null;
         var _loc9_:Number = NaN;
         var _loc2_:uint = getKeySize("des-cbc");
         var _loc3_:ByteArray = new ByteArray();
         _loc3_.writeUTFBytes("BabelTime");
         var _loc4_:ICipher = getCipher("des-cbc",_loc3_);
         var _loc5_:ByteArray = new ByteArray();
         _loc5_.writeUTFBytes("32210967");
         if(_loc4_ is IVMode)
         {
            _loc8_ = _loc4_ as IVMode;
            _loc8_.IV = _loc5_;
         }
         var _loc6_:String = "";
         while(param1)
         {
            _loc9_ = param1 % 256;
            param1 = (param1 - _loc9_) / 256;
            _loc6_ = String.fromCharCode(_loc9_) + _loc6_;
         }
         var _loc7_:ByteArray = new ByteArray();
         _loc7_.writeMultiByte(_loc6_,"iso-8859-1");
         _loc4_.encrypt(_loc7_);
         return Hex.fromArray(_loc7_);
      }
      
      public static function getCipher(param1:String, param2:ByteArray, param3:IPad = null) : ICipher
      {
         var _loc5_:ICipher = null;
         var _loc4_:Array = param1.split("-");
         switch(_loc4_[0])
         {
            case "simple":
               _loc4_.shift();
               param1 = _loc4_.join("-");
               _loc5_ = getCipher(param1,param2,param3);
               if(_loc5_ is IVMode)
               {
                  return new SimpleIVMode(_loc5_ as IVMode);
               }
               return _loc5_;
            case "aes":
            case "aes128":
            case "aes192":
            case "aes256":
               _loc4_.shift();
               if(param2.length * 8 == _loc4_[0])
               {
                  _loc4_.shift();
               }
               return getMode(_loc4_[0],new AESKey(param2),param3);
            case "bf":
            case "blowfish":
               _loc4_.shift();
               return getMode(_loc4_[0],new BlowFishKey(param2),param3);
            case "des":
               _loc4_.shift();
               if(_loc4_[0] != "ede" && _loc4_[0] != "ede3")
               {
                  return getMode(_loc4_[0],new DESKey(param2),param3);
               }
               if(_loc4_.length == 1)
               {
                  _loc4_.push("ecb");
               }
               break;
            case "3des":
            case "des3":
               break;
            case "xtea":
               _loc4_.shift();
               return getMode(_loc4_[0],new XTeaKey(param2),param3);
            case "rc4":
               _loc4_.shift();
               return new ARC4(param2);
            default:
               return null;
         }
         _loc4_.shift();
         return getMode(_loc4_[0],new TripleDESKey(param2),param3);
      }
      
      public static function getKeySize(param1:String) : uint
      {
         var _loc2_:Array = param1.split("-");
         switch(_loc2_[0])
         {
            case "simple":
               _loc2_.shift();
               return getKeySize(_loc2_.join("-"));
            case "aes128":
               return 16;
            case "aes192":
               return 24;
            case "aes256":
               return 32;
            case "aes":
               _loc2_.shift();
               return parseInt(_loc2_[0]) / 8;
            case "bf":
            case "blowfish":
               return 16;
            case "des":
               _loc2_.shift();
               switch(_loc2_[0])
               {
                  case "ede":
                     return 16;
                  case "ede3":
                     return 24;
                  default:
                     return 8;
               }
               break;
            case "3des":
            case "des3":
               return 24;
            case "xtea":
               return 8;
            case "rc4":
               if(parseInt(_loc2_[1]) > 0)
               {
                  return parseInt(_loc2_[1]) / 8;
               }
               return 16;
            default:
               return 0;
         }
      }
      
      private static function getMode(param1:String, param2:ISymmetricKey, param3:IPad = null) : IMode
      {
         switch(param1)
         {
            case "ecb":
               return new ECBMode(param2,param3);
            case "cfb":
               return new CFBMode(param2,param3);
            case "cfb8":
               return new CFB8Mode(param2,param3);
            case "ofb":
               return new OFBMode(param2,param3);
            case "ctr":
               return new CTRMode(param2,param3);
            case "cbc":
         }
         return new CBCMode(param2,param3);
      }
      
      public static function getHash(param1:String) : IHash
      {
         switch(param1)
         {
            case "md2":
               return new MD2();
            case "md5":
               return new MD5();
            case "sha":
            case "sha1":
               return new SHA1();
            case "sha224":
               return new SHA224();
            case "sha256":
               return new SHA256();
            default:
               return null;
         }
      }
      
      public static function getHMAC(param1:String) : HMAC
      {
         var _loc2_:Array = param1.split("-");
         if(_loc2_[0] == "hmac")
         {
            _loc2_.shift();
         }
         var _loc3_:uint = 0;
         if(_loc2_.length > 1)
         {
            _loc3_ = parseInt(_loc2_[1]);
         }
         return new HMAC(getHash(_loc2_[0]),_loc3_);
      }
      
      public static function getPad(param1:String) : IPad
      {
         switch(param1)
         {
            case "null":
               return new NullPad();
            case "pkcs5":
         }
         return new PKCS5();
      }
      
      public static function getRSA(param1:String, param2:String) : RSAKey
      {
         return RSAKey.parsePublicKey(param2,param1);
      }
   }
}

