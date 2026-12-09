package bloodwar.view
{
   import bloodwar.mediator.BloodWarExitMediator;
   import bloodwar.proxy.BloodWarProxy;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class BloodWarExitWindow extends PopUpWindow
   {
      
      public var tipLabel:Label;
      
      public var myCloseBtn:Button;
      
      public function BloodWarExitWindow(param1:int = 100, param2:int = 100, param3:UISkin = null, param4:Boolean = false)
      {
         super(400,200,UIManager.getUISkin("BloodWarIcon6"),false);
         this.isLive = false;
         addChild(this.tipLabel = new Label(Globalization.getString("bloodwar.56"),TextFormatLib.format_0xFFB932_12px));
         this.tipLabel.x = 80;
         this.tipLabel.y = 80;
         addChild(this.myCloseBtn = new Button(Globalization.getString("Gl.161")));
         this.myCloseBtn.x = 100;
         this.myCloseBtn.y = 140;
         AppFacade.instance.registerMediator(new BloodWarExitMediator(BloodWarExitMediator.NAME,this));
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
         AppFacade.instance.removeMediator(BloodWarExitMediator.NAME);
         super.dispose();
      }
   }
}

