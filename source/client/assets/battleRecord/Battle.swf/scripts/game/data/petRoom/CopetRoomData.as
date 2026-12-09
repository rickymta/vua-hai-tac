package game.data.petRoom
{
   import game.data.BindableData;
   import game.manager.XmlManager;
   import game.net.NetConst;
   
   public class CopetRoomData extends BindableData
   {
      
      private var _copetIds:Array = [];
      
      private var _copetAwards:Object = {};
      
      private var _propertyFixIdArr:Array = [];
      
      private var _propertyFixNumArr:Array = [];
      
      public var needAddPetIdStr:String;
      
      public function CopetRoomData()
      {
         super();
      }
      
      override protected function getRemoteMethod() : String
      {
         return NetConst.CS_COPET_GETUSERPETCOLLECTIONINFO;
      }
      
      override protected function parseProtoData(param1:Object) : void
      {
         if(param1 != null && param1.length != 0)
         {
            this._copetIds = param1.ids;
            this._copetAwards = param1.prized;
         }
         this.upDataValue();
      }
      
      public function get copetIds() : Array
      {
         return this._copetIds;
      }
      
      public function set copetIds(param1:Array) : void
      {
         this._copetIds = param1;
         this.upDataValue();
      }
      
      private function upDataValue() : void
      {
         var _loc4_:int = 0;
         var _loc14_:int = 0;
         var _loc15_:int = 0;
         var _loc1_:XMLList = XmlManager.getXml("petattached_illustrations").petattached_illustrations;
         var _loc2_:String = _loc1_.attribute("addNum");
         var _loc3_:Array = _loc2_.split("|");
         this.needAddPetIdStr = _loc1_.attribute("id");
         var _loc5_:int = this._copetIds ? int(this._copetIds.length) : 0;
         if(_loc5_ >= int(_loc3_[_loc3_.length - 1]))
         {
            _loc4_ = _loc3_.length - 1;
         }
         else
         {
            if(_loc5_ < int(_loc3_[0]))
            {
               this._propertyFixIdArr = [];
               this._propertyFixNumArr = [];
               return;
            }
            if(_loc5_ == int(_loc3_[0]))
            {
               _loc4_ = 0;
            }
            else
            {
               _loc14_ = 1;
               while(_loc14_ < _loc3_.length)
               {
                  _loc15_ = _loc14_ - 1;
                  if(int(_loc3_[_loc15_]) <= _loc5_ && _loc5_ < int(_loc3_[_loc14_]))
                  {
                     _loc4_ = _loc15_;
                     break;
                  }
                  _loc14_++;
               }
            }
         }
         var _loc6_:String = _loc1_.attribute("addAffix");
         var _loc7_:Array = _loc6_.split(",");
         var _loc8_:String = _loc1_.attribute("addAffixNum");
         var _loc9_:Array = _loc8_.split(",");
         var _loc10_:Array = [];
         var _loc11_:Array = [];
         this._propertyFixIdArr = [];
         this._propertyFixNumArr = [];
         var _loc12_:int = 0;
         while(_loc12_ < _loc3_.length)
         {
            _loc10_.push(_loc7_[_loc12_].split("|"));
            _loc11_.push(_loc9_[_loc12_].split("|"));
            _loc12_++;
         }
         var _loc13_:int = 0;
         while(_loc13_ < _loc10_[_loc4_].length)
         {
            this._propertyFixIdArr.push(int(_loc10_[_loc4_][_loc13_]));
            this._propertyFixNumArr.push(int(_loc11_[_loc4_][_loc13_]));
            _loc13_++;
         }
      }
      
      public function addPropertyValue(param1:int) : Number
      {
         if(!this._copetIds || this._copetIds.length == 0)
         {
            return 0;
         }
         if(this._propertyFixIdArr.length == 0)
         {
            return 0;
         }
         var _loc2_:int = this._propertyFixIdArr.indexOf(param1);
         if(_loc2_ != -1)
         {
            return this._propertyFixNumArr[_loc2_];
         }
         return 0;
      }
   }
}

