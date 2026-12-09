package sailBoat.mvc.mc
{
   import flash.display.Sprite;
   import game.manager.UIManager;
   import game.modules.world.view.com.PortShip;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   
   public class BoatInfoBoxMC extends Sprite
   {
      
      public var ship:PortShip;
      
      public var txt_boat:Label;
      
      public var lv_task:UISkin;
      
      public function BoatInfoBoxMC()
      {
         super();
         graphics.beginFill(0,0.8);
         graphics.drawCircle(77,64,60);
         graphics.endFill();
         this.ship = new PortShip();
         this.ship.x = 80;
         this.ship.y = 95;
         this.ship.scaleX = -0.8;
         this.ship.scaleY = 0.8;
         addChild(this.ship);
         var _loc1_:UISkin = UIManager.getUISkin("boatInfo_bg");
         addChild(_loc1_);
         this.txt_boat = new Label("",TextFormatLib.format_0xFFEECD_12px);
         this.txt_boat.autoSize = "center";
         this.txt_boat.x = 20;
         this.txt_boat.y = 105.5;
         this.txt_boat.width = 116;
         addChild(this.txt_boat);
         this.lv_task = UIManager.getUISkin("Lv1");
         this.lv_task.x = 80;
         this.lv_task.y = 88;
         addChild(this.lv_task);
      }
   }
}

