package astrolabe.view
{
   import astrolabe.mediator.AstrolabeResetMediator;
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.ClassFactory;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.list.List;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class AstrolabeReset extends PopUpWindow
   {
      
      public static const ASTROLABE_RESET_RADIO_CHECK:String = "ASTROLABE_RESET_RADIO_CHECK";
      
      public static const NAME:String = "AstrolabeReset";
      
      private var info:Label;
      
      private var line:UISkin;
      
      public var list:List;
      
      public var confirm:Button;
      
      private var cancel:Button;
      
      private var smallBg:UISkin;
      
      public function AstrolabeReset()
      {
         super(350,245);
         isLive = false;
         this.title = Globalization.getString("Globalization.402");
         this.smallBg = addChild(UIManager.getUISkin("pane_bg_light")) as UISkin;
         this.smallBg.x = 5;
         this.smallBg.y = 35;
         this.smallBg.setSize(340,170);
         this.info = addChild(new Label(Globalization.getString("Astrolabe.label.resetWin.info"),TextFormatLib.format_0xFFB932_12px)) as Label;
         this.info.wordWrap = true;
         this.info.x = 20;
         this.info.y = 50;
         this.info.width = 320;
         this.line = addChild(UIManager.getUISkin("line2")) as UISkin;
         this.line.x = 20;
         this.line.y = 95;
         this.line.setSize(310,2);
         this.list = addChild(new List(300,30,new ClassFactory(AstrolabeResetItem))) as List;
         this.list.x = 20;
         this.list.y = 105;
         this.list.canFouces = false;
         this.list.canSelected = false;
         this.confirm = addChild(new Button(Globalization.getString("Globalization.37"),null,64,UIManager.getMultiUISkin("button_big"))) as Button;
         this.confirm.x = 100;
         this.cancel = addChild(new Button(Globalization.getString("Globalization.38"),null,64,UIManager.getMultiUISkin("button_big"))) as Button;
         this.cancel.x = 186;
         this.confirm.y = this.cancel.y = 205;
         this.cancel.addEventListener(MouseEvent.CLICK,this.onCancel);
         this.regPureMVC();
      }
      
      protected function onCancel(param1:MouseEvent) : void
      {
         this.close();
      }
      
      private function regPureMVC() : void
      {
         var _loc1_:AppFacade = AppFacade.instance;
         _loc1_.registerMediator(new AstrolabeResetMediator(AstrolabeResetMediator.NAME,this));
      }
      
      private function removePureMVC() : void
      {
         var _loc1_:AppFacade = AppFacade.instance;
         _loc1_.removeMediator(AstrolabeResetMediator.NAME);
      }
      
      override public function dispose() : void
      {
         super.dispose();
         this.removePureMVC();
      }
   }
}

