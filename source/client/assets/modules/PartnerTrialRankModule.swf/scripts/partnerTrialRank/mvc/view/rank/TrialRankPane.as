package partnerTrialRank.mvc.view.rank
{
   import flash.text.TextFieldAutoSize;
   import game.events.PageNavigatorEvent;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigator;
   import mx.utils.StringUtil;
   import partnerTrialRank.mvc.proxy.data.TrialRankVO;
   import util.Globalization;
   
   public class TrialRankPane extends UISprite
   {
      
      private const ROW:int = 3;
      
      private const LINE:int = 1;
      
      public var bg:UISkin;
      
      public var champion:ChampionItem;
      
      public var heroBox:UIBox;
      
      public var pageBtn:PageNavigator;
      
      public var myRank:Label;
      
      public var myStar:Label;
      
      public var myPass:Label;
      
      private var _mcList:Vector.<RankItem>;
      
      private var _dataList:Vector.<TrialRankVO>;
      
      public function TrialRankPane()
      {
         var _loc5_:RankItem = null;
         super();
         this.bg = UIManager.getUISkin("bg_rank");
         this.bg.setSize(220,510);
         addChild(this.bg);
         var _loc1_:Label = new Label(Globalization.getString("partnerTrialRank.1"),TextFormatLib.format_0xfff5ce_14px,[FilterLib.glow_0x272727]);
         _loc1_.autoSize = TextFieldAutoSize.CENTER;
         _loc1_.x = 0;
         _loc1_.y = 2;
         _loc1_.width = 220;
         addChild(_loc1_);
         this.champion = new ChampionItem();
         this.champion.x = (this.bg.width - this.champion.width) * 0.5;
         this.champion.y = 25;
         addChild(this.champion);
         var _loc2_:UISkin = UIManager.getUISkin("group_bg");
         _loc2_.setSize(204,246);
         _loc2_.x = 8;
         _loc2_.y = 220;
         addChild(_loc2_);
         this.heroBox = new UIBox();
         this.heroBox.x = 15;
         this.heroBox.y = 228;
         this.heroBox.topSpace = 0;
         this.heroBox.leftSpace = 0;
         this.heroBox.lineMaxChildrenNumber = 1;
         this.heroBox.rowMaxChildrenNumber = 3;
         this.heroBox.rowSpace = 2;
         addChild(this.heroBox);
         this._mcList = new Vector.<RankItem>();
         var _loc3_:uint = 0;
         while(_loc3_ < this.NUM_PER_PAGE)
         {
            _loc5_ = new RankItem();
            _loc5_.visible = false;
            this.heroBox.addChild(_loc5_);
            this._mcList.push(_loc5_);
            _loc3_++;
         }
         this.pageBtn = new PageNavigator();
         this.pageBtn.init(1,1);
         this.pageBtn.x = (this.bg.width - this.pageBtn.width) * 0.5;
         this.pageBtn.y = _loc2_.y + _loc2_.height - 30;
         addChild(this.pageBtn);
         this.pageBtn.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.changePageHandler);
         var _loc4_:Label = new Label(Globalization.getString("partnerTrialRank.2"),TextFormatLib.format_0xffb932_12px,[FilterLib.glow_0x272727]);
         _loc4_.x = 30;
         _loc4_.y = this.pageBtn.y + 30;
         addChild(_loc4_);
         this.myRank = new Label("",TextFormatLib.green_12px,[FilterLib.glow_0x272727]);
         this.myRank.x = _loc4_.x + _loc4_.width + 6;
         this.myRank.y = _loc4_.y;
         addChild(this.myRank);
         _loc4_ = new Label(Globalization.getString("partnerTrialRank.3"),TextFormatLib.format_0xffb932_12px,[FilterLib.glow_0x272727]);
         _loc4_.x = 30;
         _loc4_.y = this.myRank.y + 20;
         addChild(_loc4_);
         this.myStar = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.myStar.x = _loc4_.x + _loc4_.width + 6;
         this.myStar.y = _loc4_.y;
         addChild(this.myStar);
         _loc4_ = new Label(Globalization.getString("partnerTrialRank.4"),TextFormatLib.format_0xffb932_12px,[FilterLib.glow_0x272727]);
         _loc4_.x = 108;
         _loc4_.y = this.myStar.y;
         addChild(_loc4_);
         this.myPass = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.myPass.x = _loc4_.x + _loc4_.width + 4;
         this.myPass.y = _loc4_.y;
         addChild(this.myPass);
      }
      
      public function get NUM_PER_PAGE() : int
      {
         return this.ROW * this.LINE;
      }
      
      private function changePageHandler(param1:PageNavigatorEvent) : void
      {
         this.freshPageData();
      }
      
      public function updateRankList(param1:Vector.<TrialRankVO>) : void
      {
         if(param1.length <= 0)
         {
            return;
         }
         var _loc2_:TrialRankVO = param1.shift();
         this.champion.setData(_loc2_);
         this._dataList = param1;
         var _loc3_:int = 1;
         var _loc4_:int = Math.ceil(param1.length / this.NUM_PER_PAGE);
         this.pageBtn.init(_loc3_,_loc4_);
         this.freshPageData();
      }
      
      private function freshPageData() : void
      {
         var _loc3_:uint = 0;
         var _loc4_:TrialRankVO = null;
         var _loc5_:RankItem = null;
         var _loc1_:int = int(this.pageBtn.currentPage);
         var _loc2_:uint = 0;
         while(_loc2_ < this.NUM_PER_PAGE)
         {
            _loc3_ = (_loc1_ - 1) * this.NUM_PER_PAGE + _loc2_;
            _loc4_ = _loc3_ < this._dataList.length ? this._dataList[_loc3_] : null;
            _loc5_ = this._mcList[_loc2_];
            _loc5_.clearData();
            _loc5_.visible = true;
            if(_loc4_)
            {
               _loc5_.visible = true;
               _loc5_.setData(_loc4_);
            }
            _loc2_++;
         }
      }
      
      public function updateSelfRank(param1:TrialRankVO) : void
      {
         this.myRank.text = param1.rank ? "" + param1.rank : "";
         this.myStar.text = param1.star ? StringUtil.substitute(Globalization.getString("partnerTrialRank.5"),param1.star) : Globalization.getString("user.8");
         this.myPass.text = param1.max_pass ? StringUtil.substitute(Globalization.getString("partnerTrialRank.6"),param1.max_pass) : Globalization.getString("user.8");
      }
   }
}

