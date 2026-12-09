package WorldResBattleList.ui
{
   import flash.display.MovieClip;
   import game.manager.AssetManager;
   
   public class CtrlRightBoat extends CtrlBoat
   {
      
      public function CtrlRightBoat()
      {
         super();
      }
      
      public function showBoatByBoatType(param1:int) : void
      {
         removeAllBoatTypes();
         var _loc2_:MovieClip = AssetManager.getMc("rb" + param1);
         boatTypesContaier.addChild(_loc2_);
      }
   }
}

