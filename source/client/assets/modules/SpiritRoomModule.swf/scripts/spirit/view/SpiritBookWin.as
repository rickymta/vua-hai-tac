package spirit.view
{
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import spirit.mediator.SpiritBookMediator;
   import util.Globalization;
   
   public class SpiritBookWin extends PopUpWindow
   {
      
      public var bookGroup:SpiritBookGroupComp;
      
      public var curSpiritProLb:Label;
      
      public var totalSpiritProLb:Label;
      
      private var nowLb:Label;
      
      private var nextLb:Label;
      
      private var curX:int = 12;
      
      public function SpiritBookWin()
      {
         super(900,455);
         this.isLive = false;
         this.setTitleImageData(UIManager.getUISkin("spiritBookTitle").bitmapData,-25);
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg");
         _loc1_.setSize(160,400);
         _loc1_.y = 30;
         _loc1_.x = 10;
         addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("group_bg");
         _loc2_.setSize(135,175);
         _loc2_.x = 15 + 9;
         _loc2_.y = 63;
         addChild(_loc2_);
         _loc2_ = UIManager.getUISkin("group_bg");
         _loc2_.setSize(135,175);
         _loc2_.x = 15 + 9;
         _loc2_.y = 63 + 160 + 22;
         addChild(_loc2_);
         var _loc3_:Label = new Label(Globalization.getString("spiritRoom.1"),TextFormatLib.format_0xffed89_12px);
         _loc3_.x = _loc1_.x + 46;
         _loc3_.y = _loc1_.y + 3;
         addChild(_loc3_);
         this.nowLb = new Label(Globalization.getString("spiritRoom.2"),TextFormatLib.format_0x00FF00_12px);
         this.nowLb.x = _loc1_.x + 40;
         this.nowLb.y = _loc3_.y + 35;
         addChild(this.nowLb);
         this.curSpiritProLb = new Label("",TextFormatLib.format_0x00FF00_12px);
         this.curSpiritProLb.x = _loc1_.x + 40 - this.curX;
         this.curSpiritProLb.y = this.nowLb.y + 25;
         this.curSpiritProLb.multiline = true;
         addChild(this.curSpiritProLb);
         var _loc4_:UISkin = UIManager.getUISkin("pane_bg");
         _loc4_.setSize(710,400);
         _loc4_.y = _loc1_.y;
         _loc4_.x = _loc1_.x + 170;
         addChild(_loc4_);
         var _loc5_:Label = new Label(Globalization.getString("spiritRoom.3"),TextFormatLib.format_0xffed89_12px);
         _loc5_.x = _loc4_.x + 305;
         _loc5_.y = _loc4_.y + 3;
         addChild(_loc5_);
         this.nextLb = new Label(Globalization.getString("spiritRoom.4"),TextFormatLib.format_0x00FF00_12px);
         this.nextLb.x = this.nowLb.x;
         this.nextLb.y = this.curSpiritProLb.y + 160;
         addChild(this.nextLb);
         this.totalSpiritProLb = new Label("",TextFormatLib.format_0x00FF00_12px);
         this.totalSpiritProLb.x = this.curSpiritProLb.x;
         this.totalSpiritProLb.y = this.nextLb.y + 25;
         this.totalSpiritProLb.multiline = true;
         addChild(this.totalSpiritProLb);
         this.bookGroup = new SpiritBookGroupComp();
         this.bookGroup.x = 150;
         this.bookGroup.y = 40;
         addChild(this.bookGroup);
         AppFacade.instance.registerMediator(new SpiritBookMediator(this));
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(SpiritBookMediator.NAME);
      }
   }
}

