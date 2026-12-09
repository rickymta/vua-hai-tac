package game.modules.world.view.com
{
   import flash.display.MovieClip;
   import game.manager.AssetManager;
   import mmo.Core;
   import mmo.ui.control.UISprite;
   
   public class PortShip extends UISprite
   {
      
      private var isGc:Boolean = false;
      
      private var _shipType:int;
      
      private var shipmc:MovieClip;
      
      private var isPlay:Boolean = false;
      
      public function PortShip()
      {
         super();
      }
      
      private function getIns() : MovieClip
      {
         return AssetManager.getMc("world.ship" + this._shipType);
      }
      
      public function getShipUrl(param1:int) : String
      {
         return "swfs/world/ship/" + param1 + ".swf";
      }
      
      public function play() : void
      {
         this.isPlay = true;
         this.shipmc && this.shipmc.play();
      }
      
      public function stop() : void
      {
         this.isPlay = false;
         this.shipmc && this.shipmc.stop();
      }
      
      public function loadShip(param1:int) : void
      {
         var complete:Function = null;
         var shipType:int = param1;
         complete = function():void
         {
            if(shipType != _shipType || isGc)
            {
               return;
            }
            shipmc = getIns();
            addChild(shipmc);
            if(isPlay)
            {
               shipmc.play();
            }
            else
            {
               shipmc.stop();
            }
         };
         this.clearShipMc();
         this._shipType = shipType;
         if(Core.dataLib.chkData(this.getShipUrl(shipType)))
         {
            complete();
         }
         else
         {
            Core.dataLib.load([this.getShipUrl(shipType)],complete);
         }
      }
      
      private function clearShipMc() : void
      {
         if(!this.shipmc)
         {
            return;
         }
         this.shipmc.stop();
         this.shipmc.parent.removeChild(this.shipmc);
         this.shipmc = null;
      }
      
      override public function dispose() : void
      {
         this.clearShipMc();
         this.isGc = true;
         super.dispose();
      }
   }
}

