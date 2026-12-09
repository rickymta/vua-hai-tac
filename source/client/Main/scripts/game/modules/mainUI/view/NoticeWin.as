package game.modules.mainUI.view
{
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.module.IModulePart;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.window.PopUpWindow;
   
   public class NoticeWin extends PopUpWindow implements IModulePart
   {
      
      public static const NAME:String = "game.modules.mainUI.view.NoticeWin";
      
      public function NoticeWin()
      {
         super(430,347,UIManager.getUISkin("notice_borad"));
         var _loc1_:UISkin = UIManager.getUISkin("train_bg");
         _loc1_.setSize(407,291);
         pane.addChild(_loc1_);
         closeBtn.parent.removeChild(closeBtn);
         closeBtn.removeEventListener(MouseEvent.CLICK,onExitBtnClick);
         this.closeBtn = new ImgButton(UIManager.getMultiUISkin("notice_close"));
         this.addChild(this.closeBtn);
         updatePos();
         closeBtn.y += 14;
         this.closeBtn.addEventListener(MouseEvent.CLICK,onExitBtnClick);
         var _loc2_:ScrollPane = new ScrollPane(394,274);
         _loc2_.alwaysHideScrollBar = false;
         _loc2_.x = 10;
         _loc2_.y = 10;
         pane.addChild(_loc2_);
         var _loc3_:TextFormat = TextFormatLib.format_0xFFFFFF_12px;
         _loc3_.leading = 4;
         var _loc4_:Label = new Label("",_loc3_,[FilterLib.glow_0x272727]);
         _loc3_.leading = 0;
         _loc4_.width = 378;
         _loc4_.wordWrap = true;
         _loc4_.multiline = true;
         var _loc5_:XML = XmlManager.getXml("gonggao");
         var _loc6_:String = "<font color = \'#ffed89\' size=\'14\'>" + String(_loc5_.@version) + "</font><br/>";
         _loc6_ = _loc6_ + String(_loc5_.toString());
         _loc4_.htmlText = _loc6_;
         _loc2_.addToPane(_loc4_);
         _loc2_.updateUI();
      }
      
      override public function get posHeight() : Number
      {
         return 370;
      }
   }
}

