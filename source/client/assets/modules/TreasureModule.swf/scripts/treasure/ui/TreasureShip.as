package treasure.ui
{
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.RadioButton;
   import mmo.ui.control.window.PopUpWindow;
   import treasure.mediator.TreasureShipMediator;
   import util.Globalization;
   
   public class TreasureShip extends PopUpWindow
   {
      
      public var findCap:RadioButton;
      
      public var findCloak:RadioButton;
      
      public var hurtShip:Button;
      
      public var explain:Button;
      
      public var stopShip:Button;
      
      public function TreasureShip(param1:int = 100, param2:int = 100)
      {
         super(162,142);
         this.isLive = false;
         this.findCap = new RadioButton(Globalization.getString("treasureShip.4"),TextFormatLib.format_0xFFB932_12px);
         this.findCap.x = 40;
         this.findCap.y = 40;
         this.findCap.isCheck = true;
         addChild(this.findCap);
         this.findCloak = new RadioButton(Globalization.getString("treasureShip.5"),TextFormatLib.format_0xFFB932_12px);
         this.findCloak.x = 40;
         this.findCloak.y = this.findCap.y + 22;
         addChild(this.findCloak);
         this.findCap.gpName = this.findCloak.gpName = "radiobutton";
         this.hurtShip = new Button(Globalization.getString("treasureShip.6"),null,75,UIManager.getMultiUISkin("btn_normal"));
         this.hurtShip.x = 7;
         this.hurtShip.y = this.findCloak.y + 30;
         addChild(this.hurtShip);
         this.stopShip = new Button(Globalization.getString("treasureShip.7"),null,75,UIManager.getMultiUISkin("btn_normal"));
         this.stopShip.x = 7;
         this.stopShip.y = this.findCloak.y + 30;
         this.stopShip.visible = false;
         addChild(this.stopShip);
         this.explain = new Button(Globalization.getString("treasureShip.8"),null,75,UIManager.getMultiUISkin("btn_normal"));
         this.explain.x = this.hurtShip.x + this.hurtShip.width;
         this.explain.y = this.hurtShip.y;
         addChild(this.explain);
         AppFacade.instance.registerMediator(new TreasureShipMediator(this));
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(TreasureShipMediator.NAME);
      }
   }
}

