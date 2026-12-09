package WorldResBattleList.ui
{
   import flash.display.MovieClip;
   import game.manager.AssetManager;
   
   public class CtrlLeftBoat extends CtrlBoat
   {
      
      public function CtrlLeftBoat()
      {
         super();
      }
      
      public function showBoatByBoatType(param1:int) : void
      {
         removeAllBoatTypes();
         var _loc2_:MovieClip = AssetManager.getMc("lb" + param1);
         boatTypesContaier.addChild(_loc2_);
      }
   }
}

