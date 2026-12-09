package game.data.group
{
   import flash.utils.Dictionary;
   import game.Environment;
   import game.items.framework.items.DevilFruit;
   
   public class HeroDevilFruit
   {
      
      public static const STATE_NONE:uint = 0;
      
      public static const STATE_CAN_SHOW_NOT_OPEN:uint = 1;
      
      public static const STATE_NOT_SHOW_NOT_OPEN:uint = 2;
      
      public static const STATE_CAN_SHOW_AND_OPEN_BUT_EMPTY:uint = 3;
      
      public static const STATE_CAN_SHOW_AND_OPEN_AND_HAVE_FRIUT:uint = 4;
      
      private var DevilFruitList:Vector.<DevilFruit>;
      
      private var openposition:Dictionary;
      
      public function HeroDevilFruit()
      {
         super();
         this.DevilFruitList = new Vector.<DevilFruit>();
         this.DevilFruitList.length = 3;
         this.openposition = new Dictionary();
      }
      
      public function setFruitAt(param1:DevilFruit, param2:int) : void
      {
         this.openposition[param2] = 1;
         switch(param2)
         {
            case 0:
               this.DevilFruitList[0] = param1;
               break;
            case 1:
               this.DevilFruitList[1] = param1;
               break;
            case 2:
               this.DevilFruitList[2] = param1;
         }
      }
      
      public function getDevilFruitAt(param1:int) : DevilFruit
      {
         switch(param1)
         {
            case 0:
               return this.DevilFruitList[0];
            case 1:
               return this.DevilFruitList[1];
            case 2:
               return this.DevilFruitList[2];
            default:
               return null;
         }
      }
      
      public function hasThisTypeFruit(param1:DevilFruit) : Boolean
      {
         var _loc2_:int = int(this.DevilFruitList.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if(Boolean(this.DevilFruitList[_loc3_]) && this.DevilFruitList[_loc3_].itemTemplateID == param1.itemTemplateID)
            {
               return true;
            }
            _loc3_++;
         }
         return false;
      }
      
      public function hasSamePropertyFruit(param1:DevilFruit) : Boolean
      {
         var _loc2_:int = int(this.DevilFruitList.length);
         var _loc3_:Boolean = false;
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_)
         {
            if(this.DevilFruitList[_loc4_])
            {
               _loc3_ = this.DevilFruitList[_loc4_].hasSamePropertyOrEffect(param1);
               if(_loc3_)
               {
                  break;
               }
            }
            _loc4_++;
         }
         return _loc3_;
      }
      
      public function positionState(param1:uint, param2:uint, param3:int) : uint
      {
         var _loc5_:int = 0;
         var _loc7_:Array = null;
         var _loc4_:DevilFruit = this.getDevilFruitAt(param3);
         var _loc6_:int = HeroDataUtil.indexHeroDevilAppleOpenNeedNum(param1,param3);
         if(_loc6_ == Environment.NEVER_THINK_ABOUT_IT)
         {
            return STATE_NONE;
         }
         if(param3 == 0)
         {
            if(param2 < _loc6_)
            {
               return STATE_CAN_SHOW_NOT_OPEN;
            }
            if(_loc4_ != null)
            {
               return STATE_CAN_SHOW_AND_OPEN_AND_HAVE_FRIUT;
            }
            return STATE_CAN_SHOW_AND_OPEN_BUT_EMPTY;
         }
         if(this.openposition[param3])
         {
            if(_loc4_)
            {
               return STATE_CAN_SHOW_AND_OPEN_AND_HAVE_FRIUT;
            }
            return STATE_CAN_SHOW_AND_OPEN_BUT_EMPTY;
         }
         _loc7_ = HeroDataUtil.indexHeroDevilOpenNeedItem(param1,param3);
         if(_loc7_)
         {
            return STATE_CAN_SHOW_NOT_OPEN;
         }
         return STATE_NOT_SHOW_NOT_OPEN;
      }
      
      public function get devilFruitList() : Array
      {
         var _loc1_:Array = [];
         this.DevilFruitList[0] != null && _loc1_.push(this.DevilFruitList[0]);
         this.DevilFruitList[1] != null && _loc1_.push(this.DevilFruitList[1]);
         this.DevilFruitList[2] != null && _loc1_.push(this.DevilFruitList[2]);
         return _loc1_;
      }
   }
}

