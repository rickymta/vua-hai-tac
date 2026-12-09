package underGround.view.ui
{
   import flash.display.Sprite;
   import game.events.PageNavigatorEvent;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigator;
   import util.Globalization;
   
   public class BidPreShowComp extends UISprite
   {
      
      private var _dataSkin:Label;
      
      private var itNameLb:Label;
      
      private var startPriceLb:Label;
      
      private var _btn_page:PageNavigator;
      
      private var _buyDataArr:Array;
      
      private var PAGENUM:uint = 4;
      
      private var manlyHeroObj:Object;
      
      private var itemShowSp:Sprite;
      
      private var line:UISkin;
      
      private var combg:UISkin;
      
      private var nameLb:Label;
      
      private var starPriceLb:Label;
      
      private var dayLabel:Label;
      
      private var tomorrowIcon:UISkin;
      
      private var addTicionB:Boolean = true;
      
      public function BidPreShowComp()
      {
         super();
         this.line = UIManager.getUISkin("underModuleDoubleLine");
         this.line.x = 5;
         this.line.y = -5;
         addChild(this.line);
         this.combg = UIManager.getUISkin("underGround_littlebg");
         this.combg.x = 15;
         this.combg.y = this.line.y + 35;
         this.combg.width = 245;
         this.combg.height = 310;
         addChild(this.combg);
         this.nameLb = new Label(Globalization.getString("underGroundShop.15"),TextFormatLib.format_0xffed89_12px);
         this.nameLb.x = this.combg.x + 40;
         this.nameLb.y = this.combg.y + 4;
         addChild(this.nameLb);
         this.starPriceLb = new Label(Globalization.getString("underGroundShop.31"),TextFormatLib.format_0xffed89_12px);
         this.starPriceLb.x = this.combg.x + 157;
         this.starPriceLb.y = this.nameLb.y;
         addChild(this.starPriceLb);
         this.dayLabel = new Label("",TextFormatLib.format_0xffed89_14px);
         this.dayLabel.x = this.combg.x + 73;
         this.dayLabel.y = this.line.y + 7;
         addChild(this.dayLabel);
         this.tomorrowIcon = UIManager.getUISkin("underGroundTomorrow");
         addChild(this.tomorrowIcon);
         this.itemShowSp = new Sprite();
         addChild(this.itemShowSp);
         this._btn_page = addChild(new PageNavigator()) as PageNavigator;
         this._btn_page.x = 20 + 63;
         this._btn_page.y = this.combg.y + 280;
         this._btn_page.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.changePageHandler);
      }
      
      private function changePageHandler(param1:PageNavigatorEvent) : void
      {
         this.freshData(this._buyDataArr);
      }
      
      public function setData(param1:Array, param2:int, param3:int, param4:Boolean = false) : void
      {
         this._buyDataArr = param1;
         this._btn_page.init(1,Math.ceil(param1.length / this.PAGENUM));
         if(this._btn_page.totalPage == 1)
         {
            this._btn_page.visible = false;
         }
         else
         {
            this._btn_page.visible = true;
         }
         this.freshData(param1);
         this.dayLabel.text = param3 + Globalization.getString("underGroundShop.32") + param2 + Globalization.getString("underGroundShop.33");
         if(param4)
         {
            this.tomorrowIcon.x = this.dayLabel.x + this.dayLabel.width;
            this.tomorrowIcon.y = this.line.y - 2;
            this.tomorrowIcon.visible = true;
            this.addTicionB = false;
         }
         else
         {
            this.tomorrowIcon.visible = false;
         }
      }
      
      private function freshData(param1:Array) : void
      {
         var _loc5_:int = 0;
         var _loc7_:HistoryShowLittleCp = null;
         while(this.itemShowSp.numChildren > 0)
         {
            this.itemShowSp.removeChildAt(0);
         }
         var _loc2_:int = int(this._btn_page.currentPage);
         var _loc3_:int = (_loc2_ - 1) * this.PAGENUM;
         var _loc4_:int = _loc2_ * this.PAGENUM;
         var _loc6_:int = 0;
         while(_loc3_ < _loc4_)
         {
            if(_loc3_ % 4 == 0)
            {
               _loc6_ = 0;
            }
            if(param1[_loc3_] != null)
            {
               _loc7_ = new HistoryShowLittleCp();
               _loc7_.refreshItemShowData(param1[_loc3_],false);
               _loc7_.x = 24;
               _loc7_.y = _loc6_ + 58;
               this.itemShowSp.addChild(_loc7_);
               _loc6_ += 65;
            }
            _loc3_++;
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

