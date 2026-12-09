package bloodwar.view
{
   import bloodwar.mediator.BloodWarSuccessMediator;
   import bloodwar.proxy.BloodWarProxy;
   import flash.text.TextFieldAutoSize;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class BloodWarSussceWindow extends PopUpWindow
   {
      
      public var takeBtn:Button;
      
      public var giveupBtn:Button;
      
      public var buyTakeBtn:Button;
      
      public var levelLabel:Label;
      
      public var totalLabel:Label;
      
      public var remainTakeCount:Label;
      
      public var remainBuyTakeCount:Label;
      
      public function BloodWarSussceWindow(param1:int = 100, param2:int = 100, param3:UISkin = null, param4:Boolean = false)
      {
         super(400,200,UIManager.getUISkin("BloodWarIcon6"),false);
         this.isLive = false;
         this.title = Globalization.getString("bloodwar.51");
         addChild(this.levelLabel = new Label("",TextFormatLib.format_0xFFB932_12px));
         this.levelLabel.x = 60;
         this.levelLabel.y = 30;
         addChild(this.totalLabel = new Label("",TextFormatLib.format_0xFFB932_12px));
         this.totalLabel.x = 240;
         this.totalLabel.y = this.levelLabel.y;
         addChild(this.takeBtn = new Button(Globalization.getString("bloodwar.30"),null,80));
         this.takeBtn.x = 85;
         this.takeBtn.y = 65;
         addChild(this.giveupBtn = new Button(Globalization.getString("bloodwar.31"),null,80));
         this.giveupBtn.x = this.takeBtn.x + 150;
         this.giveupBtn.y = this.takeBtn.y;
         addChild(this.remainTakeCount = new Label("",TextFormatLib.format_0xFFB932_12px));
         this.remainTakeCount.x = 200;
         this.remainTakeCount.y = 95;
         this.remainTakeCount.autoSize = TextFieldAutoSize.CENTER;
         addChild(this.buyTakeBtn = new Button(Globalization.getString("bloodwar.32"),null,100));
         this.buyTakeBtn.x = 150;
         this.buyTakeBtn.y = 115;
         addChild(this.remainBuyTakeCount = new Label("",TextFormatLib.format_0xFFB932_12px));
         this.remainBuyTakeCount.x = 200;
         this.remainBuyTakeCount.y = 155;
         this.remainBuyTakeCount.autoSize = TextFieldAutoSize.CENTER;
         this.remainBuyTakeCount.text = Globalization.getString("bloodwar.53");
         AppFacade.instance.registerMediator(new BloodWarSuccessMediator(BloodWarSuccessMediator.NAME,this));
      }
      
      override public function close() : void
      {
         var _loc1_:BloodWarProxy = AppFacade.instance.retrieveProxy(BloodWarProxy.NAME) as BloodWarProxy;
         if(_loc1_.windowMustOpen)
         {
            return;
         }
         super.close();
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.removeMediator(BloodWarSuccessMediator.NAME);
         super.dispose();
      }
   }
}

