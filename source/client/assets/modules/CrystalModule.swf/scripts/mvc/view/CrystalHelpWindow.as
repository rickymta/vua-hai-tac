package mvc.view
{
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class CrystalHelpWindow extends PopUpWindow
   {
      
      public static const NAME:String = "CrystalHelpWindow";
      
      public function CrystalHelpWindow()
      {
         super(460,360,UIManager.getUISkin("win_guide"));
         this.closeBtnVisible = false;
         this.isLive = false;
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg_light");
         _loc1_.setSize(446,292);
         _loc1_.x = -1;
         _loc1_.y = -10;
         pane.addChild(_loc1_);
         var _loc2_:ScrollPane = new ScrollPane(434,267);
         pane.addChild(_loc2_);
         var _loc3_:Label = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         _loc3_.wordWrap = true;
         _loc3_.width = 409;
         _loc3_.height = 300;
         _loc3_.x = 11;
         _loc3_.y = 0;
         _loc3_.text = XmlManager.crystalContentXML.toString();
         _loc2_.addToPane(_loc3_);
         var _loc4_:Button = new Button(Globalization.queding,null,75,UIManager.getMultiUISkin("button_big"));
         _loc4_.x = 460 - _loc4_.width >> 1;
         _loc4_.y = 360 - 40;
         this.addChild(_loc4_);
         _loc4_.addEventListener(MouseEvent.CLICK,this.onMouseClickHandler);
      }
      
      private function onMouseClickHandler(param1:MouseEvent) : void
      {
         this.close();
      }
      
      override public function get posHeight() : Number
      {
         return 345;
      }
   }
}

