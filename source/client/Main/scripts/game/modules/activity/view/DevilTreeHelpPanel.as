package game.modules.activity.view
{
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class DevilTreeHelpPanel extends PopUpWindow
   {
      
      public static const NAME:String = "DevilTreeHelpPanel";
      
      public var HEIGHT:int = 376;
      
      public var WIDTH:int = 463;
      
      private var okBtn:Button;
      
      public function DevilTreeHelpPanel(param1:int = 100, param2:int = 100, param3:UISkin = null, param4:Boolean = true)
      {
         super(this.WIDTH,this.HEIGHT,UIManager.getUISkin("win_guide"));
         this.isLive = false;
         this.closeBtnVisible = false;
         var _loc5_:UISkin = UIManager.getUISkin("pane_bg_light");
         _loc5_.setSize(446,292);
         _loc5_.x = 10;
         _loc5_.y = 35;
         this.addChild(_loc5_);
         var _loc6_:ScrollPane = new ScrollPane(448,272);
         _loc6_.y = 42;
         this.addChild(_loc6_);
         var _loc7_:UISprite = new UISprite();
         _loc7_.x = -8;
         _loc6_.addToPane(_loc7_);
         var _loc8_:Label = new Label("",TextFormatLib.format_verdana_0xffed89_12px);
         _loc8_.x = 36;
         _loc8_.width = 390;
         _loc8_.wordWrap = true;
         _loc8_.mouseEnabled = false;
         _loc8_.multiline = true;
         var _loc9_:XMLList = XmlManager.getXml("treeContent").children();
         var _loc10_:String = _loc9_.toString();
         _loc8_.text = _loc10_;
         _loc7_.addChild(_loc8_);
         this.okBtn = new Button(Globalization.queding,null,75,UIManager.getMultiUISkin("button_big"));
         this.okBtn.x = 190;
         this.okBtn.y = 331;
         this.addChild(this.okBtn);
         this.okBtn.addEventListener(MouseEvent.CLICK,this.onMouseClick);
      }
      
      private function onMouseClick(param1:MouseEvent) : void
      {
         this.close();
      }
      
      override public function get posHeight() : Number
      {
         return this.HEIGHT;
      }
   }
}

