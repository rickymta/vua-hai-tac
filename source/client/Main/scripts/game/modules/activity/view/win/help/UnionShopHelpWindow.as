package game.modules.activity.view.win.help
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class UnionShopHelpWindow extends PopUpWindow
   {
      
      public static const NAME:String = "UnionShopHelpWindow";
      
      private var helpLbl:Label;
      
      public var confirmBtn:Button;
      
      private var groupBg:UISkin;
      
      public function UnionShopHelpWindow()
      {
         super(405,230,UIManager.getUISkin("win_guide"),false);
         this.initUI();
      }
      
      private function initUI() : void
      {
         this.groupBg = UIManager.getUISkin("group_bg");
         addChild(this.groupBg);
         this.groupBg.width = 390;
         this.groupBg.height = 190;
         this.groupBg.x = 8;
         this.groupBg.y = 25;
         var _loc1_:ScrollPane = new ScrollPane(395,140);
         _loc1_.y = 35;
         this.addChild(_loc1_);
         var _loc2_:Sprite = new Sprite();
         _loc2_.x = -5;
         _loc1_.addToPane(_loc2_);
         var _loc3_:String = XmlManager.unionShopXml.guild_shop.attribute("help");
         var _loc4_:TextFormat = new TextFormat("Verdana",12,16772489);
         _loc4_.leading = 5;
         this.helpLbl = new Label("",_loc4_);
         this.helpLbl.htmlText = decodeURIComponent(_loc3_.replace(/\\n/g,"\n"));
         this.helpLbl.x = 20;
         this.helpLbl.y = 0;
         this.helpLbl.width = 395;
         this.helpLbl.multiline = true;
         this.helpLbl.wordWrap = true;
         _loc2_.addChild(this.helpLbl);
         this.confirmBtn = new Button(Globalization.getString("Gl.161"),null,80,UIManager.getMultiUISkin("button_big"));
         addChild(this.confirmBtn);
         this.confirmBtn.x = 160;
         this.confirmBtn.y = 170;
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
      
      override public function get posHeight() : Number
      {
         return 230;
      }
   }
}

