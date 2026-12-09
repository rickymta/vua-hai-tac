package display
{
   import controler.BattleConstNames;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.Sprite;
   import flash.utils.getDefinitionByName;
   
   public class AttactionNumber extends Sprite
   {
      
      private var numberList:Vector.<BitmapData>;
      
      private var nType:int;
      
      public function AttactionNumber()
      {
         super();
         this.numberList = new Vector.<BitmapData>();
      }
      
      public function showNumber(param1:int, param2:int = 1) : void
      {
         var _loc3_:Bitmap = null;
         var _loc8_:String = null;
         var _loc9_:uint = 0;
         var _loc4_:String = param1.toString();
         var _loc5_:int = 0;
         var _loc6_:uint = uint(_loc4_.length);
         if(param2 == 1)
         {
            if(param1 > 0)
            {
               _loc5_ = 0;
               _loc3_ = new Bitmap(new (getDefinitionByName("hong_jian") as Class)());
               this.addChild(_loc3_);
               _loc3_.x = 2;
               _loc3_.y = 5;
            }
            else
            {
               _loc5_ = 1;
               _loc4_ = _loc4_.substr(1,_loc4_.length);
               _loc6_ = uint(_loc4_.length);
               _loc3_ = new Bitmap(new (getDefinitionByName("lu_plus") as Class)());
               this.addChild(_loc3_);
            }
         }
         else
         {
            _loc8_ = "";
            if(param2 == BattleConstNames.WATER_INDEX)
            {
               _loc8_ = "lan_";
            }
            else if(param2 == BattleConstNames.WIND_INDEX)
            {
               _loc8_ = "lu_";
            }
            else if(param2 == BattleConstNames.FIRE_INDEX)
            {
               _loc8_ = "hong_";
            }
            else if(param2 == BattleConstNames.THUDER_INDEX)
            {
               _loc8_ = "cheng_";
            }
            else
            {
               _loc8_ = "hong_";
            }
            if(param1 > 0)
            {
               _loc8_ += "jian";
            }
            else
            {
               _loc8_ += "plus";
            }
            _loc3_ = new Bitmap(new (getDefinitionByName(_loc8_) as Class)());
            this.addChild(_loc3_);
            _loc5_ = param2;
         }
         var _loc7_:uint = 0;
         while(_loc7_ < _loc6_)
         {
            if(_loc4_.charAt(_loc7_) != "-")
            {
               _loc9_ = uint(_loc4_.charAt(_loc7_));
               _loc3_ = new Bitmap(this.getSingleNumberBitmapData(_loc9_,_loc5_));
               this.addChild(_loc3_);
               _loc3_.x = (_loc7_ + 1) * 20;
            }
            _loc7_++;
         }
      }
      
      private function getSingleNumberBitmapData(param1:uint, param2:uint = 1) : BitmapData
      {
         var _loc3_:BitmapData = null;
         var _loc4_:String = "";
         if(param2 == 1)
         {
            _loc4_ = "lu_";
         }
         else if(param2 == 0)
         {
            _loc4_ = "hong_";
         }
         else if(param2 == BattleConstNames.WATER_INDEX)
         {
            _loc4_ = "lan_";
         }
         else if(param2 == BattleConstNames.WIND_INDEX)
         {
            _loc4_ = "lu_";
         }
         else if(param2 == BattleConstNames.FIRE_INDEX)
         {
            _loc4_ = "hong_";
         }
         else if(param2 == BattleConstNames.THUDER_INDEX)
         {
            _loc4_ = "cheng_";
         }
         else
         {
            _loc4_ = "cheng_";
         }
         if(param1 >= 0 && param1 <= 9)
         {
            _loc3_ = new (getDefinitionByName(_loc4_ + param1) as Class)();
         }
         else
         {
            _loc3_ = new (getDefinitionByName(_loc4_ + 0) as Class)();
         }
         return _loc3_;
      }
      
      public function reset() : void
      {
         var _loc1_:uint = 0;
         var _loc2_:uint = 0;
         if(this.numberList)
         {
            _loc1_ = this.numberList.length;
            _loc2_ = 0;
            while(_loc2_ < _loc1_)
            {
               this.numberList[_loc2_].dispose();
               _loc2_++;
            }
            this.numberList.length = 0;
         }
      }
   }
}

