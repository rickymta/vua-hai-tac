package game.data.petRoom
{
   import game.data.BindableData;
   import game.manager.XmlManager;
   import game.net.NetConst;
   
   public class PetRoomData extends BindableData
   {
      
      public var petNum:int;
      
      private var propertyFixIdArr:Array = [];
      
      private var propertyFixNumArr:Array = [];
      
      public var petsArr:Array = [];
      
      public function PetRoomData()
      {
         super();
      }
      
      override protected function getRemoteMethod() : String
      {
         return NetConst.CS_GET_PETROOM_INFO;
      }
      
      override protected function parseProtoData(param1:Object) : void
      {
         if(param1 != null)
         {
            this.petsArr = param1.ids;
            this.petNum = this.petsArr.length;
         }
         this.upDataValue(this.petNum);
      }
      
      public function proPertyValue(param1:int) : int
      {
         if(this.petNum == 0)
         {
            return 0;
         }
         if(this.propertyFixIdArr.length == 0)
         {
            return 0;
         }
         var _loc2_:int = this.propertyFixIdArr.indexOf(param1);
         if(_loc2_ != -1)
         {
            return this.propertyFixNumArr[_loc2_];
         }
         return 0;
      }
      
      public function upDataValue(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc13_:int = 0;
         var _loc14_:int = 0;
         var _loc2_:String = XmlManager.petRoomXML.pet_illustrations.attribute("addNum");
         var _loc3_:Array = _loc2_.split("|");
         if(param1 >= int(_loc3_[_loc3_.length - 1]))
         {
            _loc4_ = _loc3_.length - 1;
         }
         else
         {
            if(param1 < int(_loc3_[0]))
            {
               this.propertyFixIdArr = [];
               this.propertyFixNumArr = [];
               return;
            }
            if(param1 == int(_loc3_[0]))
            {
               _loc4_ = 0;
            }
            else
            {
               _loc13_ = 1;
               while(_loc13_ < _loc3_.length)
               {
                  _loc14_ = _loc13_ - 1;
                  if(int(_loc3_[_loc14_]) <= param1 && param1 < int(_loc3_[_loc13_]))
                  {
                     _loc4_ = _loc14_;
                     break;
                  }
                  _loc13_++;
               }
            }
         }
         var _loc5_:String = XmlManager.petRoomXML.pet_illustrations.attribute("addAffix");
         var _loc6_:Array = _loc5_.split(",");
         var _loc7_:String = XmlManager.petRoomXML.pet_illustrations.attribute("addAffixNum");
         var _loc8_:Array = _loc7_.split(",");
         var _loc9_:Array = [];
         var _loc10_:Array = [];
         this.propertyFixIdArr = [];
         this.propertyFixNumArr = [];
         var _loc11_:int = 0;
         while(_loc11_ < _loc3_.length)
         {
            _loc9_.push(_loc6_[_loc11_].split("|"));
            _loc10_.push(_loc8_[_loc11_].split("|"));
            _loc11_++;
         }
         var _loc12_:int = 0;
         while(_loc12_ < _loc9_[_loc4_].length)
         {
            this.propertyFixIdArr.push(int(_loc9_[_loc4_][_loc12_]));
            this.propertyFixNumArr.push(int(_loc10_[_loc4_][_loc12_]));
            _loc12_++;
         }
      }
   }
}

