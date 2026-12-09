package treasure.ui
{
   import flash.display.Sprite;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import treasure.events.TreasureEvent;
   
   public class MapsUI extends Sprite
   {
      
      private const MAX:uint = 5;
      
      private const PAD_LEFT:uint = 25;
      
      private const SPAN:uint = 30;
      
      public var lblTitle:Label;
      
      public var mapUIs:Array;
      
      private var cover:Sprite;
      
      public var selectIndex:uint;
      
      public function MapsUI()
      {
         var _loc3_:MapUI = null;
         super();
         this.mapUIs = new Array();
         var _loc1_:UISkin = UIManager.getUISkin("title_bg_2");
         _loc1_.width = 95;
         _loc1_.height = 28;
         var _loc2_:UISkin = UIManager.getUISkin("group_bg");
         _loc2_.width = 550;
         _loc2_.height = 125;
         _loc2_.x = 10;
         _loc2_.y = 10;
         this.addChild(_loc2_);
         var _loc4_:uint = 0;
         while(_loc4_ < this.MAX)
         {
            _loc3_ = new MapUI();
            _loc3_.x = this.PAD_LEFT + (80 + this.SPAN) * _loc4_;
            _loc3_.y = 36;
            _loc3_.index = _loc4_;
            _loc3_.addEventListener(TreasureEvent.SELECT_TREASURE_MAP,this.onSelectTreasureMap);
            addChild(_loc3_);
            this.mapUIs.push(_loc3_);
            _loc4_++;
         }
         this.addChild(_loc1_);
         this.lblTitle = new Label("",TextFormatLib.format_0xebce82_12px);
         this.lblTitle.x = 11;
         this.lblTitle.y = 5;
         addChild(this.lblTitle);
         this.cover = new Sprite();
         this.cover.graphics.beginFill(0,0.7);
         this.cover.graphics.drawRect(0,0,width,height);
         this.cover.graphics.endFill();
         addChild(this.cover);
      }
      
      public function set enabled(param1:Boolean) : void
      {
         this.cover.visible = !param1;
      }
      
      private function onSelectTreasureMap(param1:TreasureEvent) : void
      {
         var _loc2_:MapUI = null;
         var _loc3_:uint = 0;
         while(_loc3_ < this.mapUIs.length)
         {
            _loc2_ = this.mapUIs[_loc3_] as MapUI;
            _loc2_.border.visible = false;
            _loc3_++;
         }
         _loc2_ = param1.target as MapUI;
         _loc2_.border.visible = true;
         this.selectIndex = _loc2_.index;
         dispatchEvent(param1);
      }
      
      public function hideAllBorder() : void
      {
         var _loc1_:uint = 0;
         while(_loc1_ < this.MAX)
         {
            this.mapUIs[_loc1_].border.visible = false;
            _loc1_++;
         }
      }
      
      public function hideAllBorderAndOpenShadow() : void
      {
         var _loc1_:uint = 0;
         while(_loc1_ < this.MAX)
         {
            this.mapUIs[_loc1_].border.visible = false;
            this.mapUIs[_loc1_].shadow.visible = true;
            _loc1_++;
         }
      }
   }
}

