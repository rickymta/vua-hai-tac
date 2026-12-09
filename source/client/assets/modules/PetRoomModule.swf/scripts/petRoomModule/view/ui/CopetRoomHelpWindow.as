package petRoomModule.view.ui
{
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class CopetRoomHelpWindow extends PopUpWindow
   {
      
      public static const NAME:String = "CopetRoomHelpWindow";
      
      private var helpLbl:Label;
      
      public var confirmBtn:Button;
      
      private var groupBg:UISkin;
      
      public function CopetRoomHelpWindow()
      {
         super(425,315,UIManager.getUISkin("win_guide"),false);
         this.initUI();
      }
      
      private function initUI() : void
      {
         this.groupBg = UIManager.getUISkin("group_bg");
         addChild(this.groupBg);
         this.groupBg.width = 410;
         this.groupBg.height = 280;
         this.groupBg.x = 8;
         this.groupBg.y = 25;
         var _loc1_:String = XmlManager.getXml("petattached_illustrations_Content").desc.attribute("str");
         var _loc2_:TextFormat = new TextFormat("Verdana",12,16772489);
         _loc2_.leading = 5;
         this.helpLbl = new Label("",_loc2_);
         this.helpLbl.htmlText = decodeURIComponent(_loc1_.replace(/\\n/g,"\n"));
         this.helpLbl.x = 20;
         this.helpLbl.y = 30;
         this.helpLbl.width = 395;
         this.helpLbl.multiline = true;
         this.helpLbl.wordWrap = true;
         addChild(this.helpLbl);
         this.confirmBtn = new Button(Globalization.getString("Gl.161"),null,80,UIManager.getMultiUISkin("button_big"));
         addChild(this.confirmBtn);
         this.confirmBtn.x = 170;
         this.confirmBtn.y = 270;
         this.confirmBtn.addEventListener(MouseEvent.CLICK,this.closeHandler);
      }
      
      private function closeHandler(param1:MouseEvent) : void
      {
         this.close();
      }
      
      override public function close() : void
      {
         super.close();
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

