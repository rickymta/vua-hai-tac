package treasure.ui
{
   import game.manager.AssetManager;
   
   public class BoatLight extends Boat
   {
      
      private var boatLightClassNameArr:Array = ["BoatLightGreen","BoatLightBlue","BoatLightYellow","BoatLightRed","BoatLightPurple"];
      
      public function BoatLight()
      {
         super();
      }
      
      public function setBoat(param1:int) : void
      {
         addChild(AssetManager.getMc(this.boatLightClassNameArr[param1 - 2]));
      }
   }
}

