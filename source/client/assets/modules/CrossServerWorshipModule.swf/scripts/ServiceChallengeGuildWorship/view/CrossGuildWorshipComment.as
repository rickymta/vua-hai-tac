package ServiceChallengeGuildWorship.view
{
   import ServiceChallengeGuildWorship.mediator.CrossServerGuildWorshipCommentMediator;
   import game.mvc.AppFacade;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.input.TextArea;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class CrossGuildWorshipComment extends PopUpWindow
   {
      
      public static const NAME:String = "CrossGuildWorshipComment";
      
      public var label1:Label;
      
      public var label2:Label;
      
      public var input:TextArea;
      
      public var btnOk:Button;
      
      public var btnCacel:Button;
      
      public var id:int;
      
      public function CrossGuildWorshipComment()
      {
         super(308,200);
         this.isLive = false;
         this.title = Globalization.getString("servicechallengeworship.1");
         this.label1 = new Label(Globalization.getString("servicechallengeworship.2"),TextFormatLib.format_0xFFED89_12px_s);
         this.label1.x = 10;
         this.label1.y = 30;
         this.addChild(this.label1);
         this.label2 = new Label(StringUtil.substitute(Globalization.getString("servicechallengeworship.3"),32),TextFormatLib.format_0xFF0000_12px_s);
         this.label2.x = 200;
         this.label2.y = 30;
         this.addChild(this.label2);
         this.input = new TextArea("",288,94);
         this.input.x = 10;
         this.input.y = 60;
         this.input.maxChars = 32;
         this.addChild(this.input);
         this.btnOk = new Button(Globalization.getString("Globalization.37"),null,64);
         this.btnOk.x = 46;
         this.addChild(this.btnOk);
         this.btnCacel = new Button(Globalization.getString("Globalization.38"),null,64);
         this.btnCacel.x = 200;
         this.btnOk.y = this.btnCacel.y = 160;
         this.addChild(this.btnCacel);
         AppFacade.instance.registerMediator(new CrossServerGuildWorshipCommentMediator(this));
      }
      
      override public function show(param1:Object) : void
      {
         this.id = int(param1);
      }
      
      override public function close() : void
      {
         super.close();
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(CrossServerGuildWorshipCommentMediator.NAME);
      }
   }
}

