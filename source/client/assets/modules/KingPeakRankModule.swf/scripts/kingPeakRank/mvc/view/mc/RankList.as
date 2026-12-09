package kingPeakRank.mvc.view.mc
{
   import flash.events.MouseEvent;
   import flash.text.TextFieldAutoSize;
   import game.events.PageNavigatorEvent;
   import kingPeakRank.mvc.event.KingPeakRankEvent;
   import kingPeakRank.mvc.proxy.data.RankItemVO;
   import kingPeakRank.mvc.utils.KingPeakRankUtil;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigator;
   import util.Globalization;
   
   public class RankList extends UISprite
   {
      
      private const ROW:int = 10;
      
      private const LINE:int = 1;
      
      public var rank_title:Label;
      
      public var name_title:Label;
      
      public var value_title:Label;
      
      public var rankBox:UIBox;
      
      public var pageBtn:PageNavigator;
      
      private var _mcList:Vector.<RankItem>;
      
      private var _dataList:Vector.<RankItemVO>;
      
      private var _selectedPos:int;
      
      private var _selectUid:uint;
      
      private var _index:int;
      
      private var curPageNum:int;
      
      public function RankList()
      {
         var _loc2_:RankItem = null;
         super();
         this.rank_title = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.rank_title.autoSize = TextFieldAutoSize.CENTER;
         this.rank_title.x = 0;
         this.rank_title.width = 40;
         addChild(this.rank_title);
         this.name_title = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.name_title.autoSize = TextFieldAutoSize.CENTER;
         this.name_title.x = 50;
         this.name_title.width = 80;
         addChild(this.name_title);
         this.value_title = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.value_title.autoSize = TextFieldAutoSize.CENTER;
         this.value_title.x = 132;
         this.value_title.width = 84;
         addChild(this.value_title);
         this.rankBox = new UIBox();
         this.rankBox.x = 0;
         this.rankBox.y = 20;
         this.rankBox.rowMaxChildrenNumber = this.ROW;
         this.rankBox.lineMaxChildrenNumber = this.LINE;
         this.rankBox.lineSpace = 0;
         this.rankBox.rowSpace = 0;
         addChild(this.rankBox);
         this._mcList = new Vector.<RankItem>();
         var _loc1_:uint = 0;
         while(_loc1_ < this.NUM_PER_PAGE)
         {
            _loc2_ = new RankItem();
            _loc2_.visible = false;
            this.rankBox.addChild(_loc2_);
            this._mcList.push(_loc2_);
            _loc2_.addEventListener(MouseEvent.CLICK,this.click_Handler);
            _loc1_++;
         }
         this.pageBtn = new PageNavigator();
         this.pageBtn.x = 52;
         this.pageBtn.y = 222;
         addChild(this.pageBtn);
         this.pageBtn.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.changePageHandler);
      }
      
      public function get NUM_PER_PAGE() : int
      {
         return this.ROW * this.LINE;
      }
      
      public function updateData(param1:int, param2:Vector.<RankItemVO>, param3:Boolean = true, param4:int = 0) : void
      {
         this.rank_title.text = Globalization.getString("peakFightRank.42");
         this.name_title.text = Globalization.getString("peakFightRank.43");
         this._index = param1;
         this.value_title.text = this.getValueTitle();
         this._dataList = param2;
         var _loc5_:int = param3 ? 1 : int(this.pageBtn.currentPage);
         param4 = this.isDayContribution ? param4 : int(Math.ceil(this._dataList.length / this.NUM_PER_PAGE));
         this.pageBtn.init(_loc5_,param4);
         this.curPageNum = _loc5_;
         this.freshPageData();
      }
      
      private function getValueTitle() : String
      {
         switch(this._index)
         {
            case KingPeakRankUtil.TAB_DAY_CONTRIBUTION:
               return Globalization.getString("peakFightRank.44");
            case KingPeakRankUtil.TAB_DAY_PLAYER_POPULARITY:
               return Globalization.getString("peakFightRank.45");
            case KingPeakRankUtil.TAB_TOTAL_PLAYER_POPULARITY:
               return Globalization.getString("peakFightRank.46");
            default:
               return "";
         }
      }
      
      private function click_Handler(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         var _loc2_:int = this._mcList.indexOf(param1.currentTarget);
         var _loc3_:int = (this.pageBtn.currentPage - 1) * this.NUM_PER_PAGE + _loc2_;
         if(_loc3_ < 0 || !this._dataList[_loc3_])
         {
            return;
         }
         this._mcList[this._selectedPos % this.NUM_PER_PAGE].setSelect(false);
         this._selectedPos = _loc3_;
         this._selectUid = this._dataList[this._selectedPos].pid;
         this._mcList[_loc2_].setSelect(true);
      }
      
      private function changePageHandler(param1:PageNavigatorEvent) : void
      {
         if(this.isDayContribution)
         {
            dispatchEvent(new KingPeakRankEvent(KingPeakRankEvent.DAY_CONTRIBUTION_LIST_CHANGE_PAGE,this.pageBtn.currentPage));
         }
         else
         {
            this.freshPageData();
         }
      }
      
      private function freshPageData() : void
      {
         var _loc3_:uint = 0;
         var _loc4_:RankItemVO = null;
         var _loc5_:RankItem = null;
         var _loc1_:int = this.isDayContribution ? 1 : int(this.pageBtn.currentPage);
         var _loc2_:uint = 0;
         while(_loc2_ < this.NUM_PER_PAGE)
         {
            _loc3_ = (_loc1_ - 1) * this.NUM_PER_PAGE + _loc2_;
            _loc4_ = _loc3_ < this._dataList.length ? this._dataList[_loc3_] : null;
            _loc5_ = this._mcList[_loc2_];
            _loc5_.clearInfo();
            _loc5_.visible = false;
            if(_loc4_)
            {
               _loc5_.visible = true;
               _loc5_.setData(this._index,_loc3_,_loc4_,this.curPageNum);
            }
            _loc2_++;
         }
      }
      
      private function get isDayContribution() : Boolean
      {
         return KingPeakRankUtil.TAB_DAY_CONTRIBUTION == this._index;
      }
   }
}

