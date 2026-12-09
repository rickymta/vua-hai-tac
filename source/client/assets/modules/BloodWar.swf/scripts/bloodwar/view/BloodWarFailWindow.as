package bloodwar.view
{
   import bloodwar.mediator.BloodWarFailMediator;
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
   
   public class BloodWarFailWindow extends PopUpWindow
   {
      
      public var takeBtn:Button;
      
      public var giveupBtn:Button;
      
      public var buyTakeBtn:Button;
      
      public var levelLabel:Label;
      
      public var totalLabel:Label;
      
      public var tipLabel:Label;
      
      private var tipLabel2:Label;
      
      public function BloodWarFailWindow(param1:int = 100, param2:int = 100, param3:UISkin = null, param4:Boolean = false)
      {
         super(400,160,UIManager.getUISkin("BloodWarIcon6"),false);
         this.isLive = false;
         addChild(this.levelLabel = new Label("",TextFormatLib.format_0xFFB932_12px));
         this.levelLabel.x = 80;
         this.levelLabel.y = 30;
         addChild(this.totalLabel = new Label("",TextFormatLib.format_0xFFB932_12px));
         this.totalLabel.x = 210;
         this.totalLabel.y = this.levelLabel.y;
         addChild(this.tipLabel = new Label(Globalization.getString("bloodwar.55"),TextFormatLib.format_0xFFB932_12px));
         this.tipLabel.x = 105;
         this.tipLabel.y = 55;
         addChild(this.takeBtn = new Button(Globalization.getString("bloodwar.37"),null,80));
         this.takeBtn.x = 100;
         this.takeBtn.y = 95;
         addChild(this.giveupBtn = new Button(Globalization.getString("bloodwar.36"),null,80));
         this.giveupBtn.x = 220;
         this.giveupBtn.y = this.takeBtn.y;
         addChild(this.tipLabel2 = new Label("",TextFormatLib.grey_12px));
         this.tipLabel2.x = 200;
         this.tipLabel2.y = 130;
         this.tipLabel2.autoSize = TextFieldAutoSize.CENTER;
         this.tipLabel2.text = Globalization.getString("bloodwar.81");
         AppFacade.instance.registerMediator(new BloodWarFailMediator(BloodWarFailMediator.NAME,this));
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
         AppFacade.instance.removeMediator(BloodWarFailMediator.NAME);
         super.dispose();
      }
   }
}

