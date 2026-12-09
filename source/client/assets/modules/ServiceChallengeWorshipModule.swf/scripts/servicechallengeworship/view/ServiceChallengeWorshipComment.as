package servicechallengeworship.view
{
   import flash.display.DisplayObject;
   import game.mvc.AppFacade;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.input.TextArea;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import servicechallengeworship.mediator.ServiceChallengeWorshipCommentMediator;
   import servicechallengeworship.util.ServiceChallengeWorshipUtil;
   import util.Globalization;
   
   public class ServiceChallengeWorshipComment extends PopUpWindow
   {
      
      public var label1:Label;
      
      public var label2:Label;
      
      public var input:TextArea;
      
      public var btnOk:Button;
      
      public var btnCacel:Button;
      
      public function ServiceChallengeWorshipComment(param1:int = 100, param2:int = 100, param3:UISkin = null, param4:Boolean = true)
      {
         var _loc5_:DisplayObject = null;
         super(308,200);
         this.title = Globalization.getString("servicechallengeworship.1");
         this.isLive = false;
         this.label1 = addChild(new Label(Globalization.getString("servicechallengeworship.2"),TextFormatLib.format_0xFFED89_12px_s)) as Label;
         this.label1.x = 10;
         this.label1.y = 30;
         this.label2 = addChild(new Label(StringUtil.substitute(Globalization.getString("servicechallengeworship.3"),ServiceChallengeWorshipUtil.inputLimit),TextFormatLib.format_0xFF0000_12px_s)) as Label;
         this.label2.x = 200;
         this.label2.y = 30;
         this.input = addChild(new TextArea("",288,94)) as TextArea;
         this.input.x = 10;
         this.input.y = 60;
         this.input.maxChars = ServiceChallengeWorshipUtil.inputLimit;
         this.btnOk = addChild(new Button(Globalization.getString("Globalization.37"),null,64)) as Button;
         this.btnOk.x = 46;
         this.btnCacel = addChild(new Button(Globalization.getString("Globalization.38"),null,64)) as Button;
         this.btnCacel.x = 200;
         this.btnOk.y = this.btnCacel.y = 160;
         this.regPureMVC();
      }
      
      private function regPureMVC() : void
      {
         var _loc1_:AppFacade = AppFacade.instance;
         _loc1_.registerMediator(new ServiceChallengeWorshipCommentMediator(ServiceChallengeWorshipCommentMediator.NAME,this));
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.removeMediator(ServiceChallengeWorshipCommentMediator.NAME);
         super.dispose();
      }
   }
}

