package game.modules.activity.view.win.help
{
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
   
   public class StrongWorldHelpWindow extends PopUpWindow
   {
      
      public static const NAME:String = "StrongWorldHelpWindow";
      
      private var _width:Number = 463;
      
      private var _height:Number = 376;
      
      private var helpLbl:Label;
      
      public function StrongWorldHelpWindow()
      {
         var _loc5_:Button = null;
         super(this._width,this._height);
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg_light");
         _loc1_.x = 8;
         _loc1_.y = 34;
         _loc1_.setSize(446,292);
         this.addChild(_loc1_);
         var _loc2_:ScrollPane = new ScrollPane(428,272);
         _loc2_.y = 42;
         _loc2_.x = 20;
         this.addChild(_loc2_);
         var _loc3_:String = XmlManager.strongWorldXml.strongWorld.attribute("content");
         var _loc4_:TextFormat = new TextFormat("Verdana",12,16772489);
         _loc4_.leading = 5;
         this.helpLbl = new Label("",_loc4_);
         this.helpLbl.htmlText = decodeURIComponent(_loc3_.replace(/\\n/g,"\n"));
         this.helpLbl.x = 20;
         this.helpLbl.y = 0;
         this.helpLbl.width = 395;
         this.helpLbl.multiline = true;
         this.helpLbl.wordWrap = true;
         _loc2_.addToPane(this.helpLbl);
         _loc5_ = new Button(Globalization.getString("matchRule.1"),null,75,UIManager.getMultiUISkin("button_big"));
         _loc5_.x = this._width - _loc5_.width >> 1;
         _loc5_.y = this._height - 40;
         this.addChild(_loc5_);
         _loc5_.addEventListener(MouseEvent.CLICK,this.onClick);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         this.close();
      }
      
      override public function get posHeight() : Number
      {
         return this._height;
      }
   }
}

