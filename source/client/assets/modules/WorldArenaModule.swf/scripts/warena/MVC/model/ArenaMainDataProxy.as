package warena.MVC.model
{
   import com.hurlant.crypto.Crypto;
   import com.hurlant.crypto.symmetric.ICipher;
   import com.hurlant.crypto.symmetric.IVMode;
   import com.hurlant.util.Hex;
   import flash.display.Bitmap;
   import flash.utils.ByteArray;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import warena.model.PlayerArenaModel;
   import warena.model.toplist.ArenaLuckListModel;
   import warena.model.toplist.ArenaTopListModel;
   
   public class ArenaMainDataProxy extends Proxy
   {
      
      public static const NAME:String = "AreanaMainDataProxy";
      
      private var _arenaModel:PlayerArenaModel;
      
      private var _postionList:ArenaTopListModel;
      
      private var _luckList:ArenaLuckListModel;
      
      public var backgroundImg:Bitmap;
      
      private var _protypedata:Object;
      
      public function ArenaMainDataProxy()
      {
         super(NAME);
      }
      
      override public function onRegister() : void
      {
         this._arenaModel = new PlayerArenaModel();
         this._postionList = new ArenaTopListModel();
         this._luckList = new ArenaLuckListModel();
      }
      
      override public function onRemove() : void
      {
         if(Boolean(this.backgroundImg) && Boolean(this.backgroundImg.bitmapData))
         {
            this.backgroundImg.bitmapData.dispose();
            this.backgroundImg = null;
         }
         this._luckList = null;
         this._postionList = null;
         this._arenaModel = null;
      }
      
      public function encryptNumber(param1:Number) : String
      {
         var _loc2_:IVMode = null;
         var _loc3_:Number = NaN;
         var _loc4_:uint = uint(Crypto.getKeySize("des-cbc"));
         var _loc5_:ByteArray = new ByteArray();
         _loc5_.writeUTFBytes("BabelTime");
         var _loc6_:ICipher = Crypto.getCipher("des-cbc",_loc5_);
         var _loc7_:ByteArray = new ByteArray();
         _loc7_.writeUTFBytes("32210967");
         if(_loc6_ is IVMode)
         {
            _loc2_ = _loc6_ as IVMode;
            _loc2_.IV = _loc7_;
         }
         var _loc8_:String = "";
         while(param1)
         {
            _loc3_ = param1 % 256;
            param1 = (param1 - _loc3_) / 256;
            _loc8_ = String.fromCharCode(_loc3_) + _loc8_;
         }
         var _loc9_:ByteArray = new ByteArray();
         _loc9_.writeMultiByte(_loc8_,"iso-8859-1");
         _loc6_.encrypt(_loc9_);
         return Hex.fromArray(_loc9_);
      }
      
      public function get getClearCDCostGold() : int
      {
         var _loc1_:int = 0;
         if(this._arenaModel.isBattleInCD)
         {
            this._arenaModel.refreshCD();
            _loc1_ = this._arenaModel.coolDownTime;
            return Math.ceil(_loc1_ / 60) * 2;
         }
         return 0;
      }
      
      private function prase() : void
      {
         this._arenaModel = new PlayerArenaModel();
      }
      
      public function get protypedata() : Object
      {
         return this._protypedata;
      }
      
      public function set protypedata(param1:Object) : void
      {
         this._protypedata = param1;
      }
      
      public function get arenaModel() : PlayerArenaModel
      {
         return this._arenaModel;
      }
      
      public function get postionList() : ArenaTopListModel
      {
         return this._postionList;
      }
      
      public function get luckList() : ArenaLuckListModel
      {
         return this._luckList;
      }
   }
}

