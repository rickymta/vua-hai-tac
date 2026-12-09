package halloffame.util
{
   import game.events.PageNavigatorEvent;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigatorEnhance;
   import util.Globalization;
   import util.dt.RealTimer;
   
   public class HallOfFameRankList extends UISprite
   {
      
      public var pageNavigator_btn:PageNavigatorEnhance;
      
      public var myRank:Label;
      
      public var myPassNum:Label;
      
      public var sp:UISprite;
      
      private var title:Label;
      
      private var _type:int;
      
      private var _data:Object;
      
      public var freshBtn:Button;
      
      public var timesTxt:Label;
      
      private var realTimer:RealTimer;
      
      public function HallOfFameRankList()
      {
         var _loc6_:UISkin = null;
         super();
         var _loc1_:UISkin = UIManager.getUISkin("black_bg4");
         _loc1_.setSize(210,340);
         addChild(_loc1_);
         this.title = new Label(Globalization.getString("peakKingFight.8"),TextFormatLib.gold_14px);
         this.title.y = 15;
         this.title.x = 65;
         addChild(this.title);
         var _loc2_:Label = new Label(Globalization.getString("PushTowerFightTuituPan.20"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc2_.x = 12;
         _loc2_.y = 49;
         addChild(_loc2_);
         var _loc3_:Label = new Label(Globalization.getString("PushTowerFightTuituPan.21"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc3_.x = 75;
         _loc3_.y = 49;
         addChild(_loc3_);
         var _loc4_:UISkin = UIManager.getUISkin("hallOfFameMedalIcon");
         addChild(_loc4_);
         _loc4_.x = 138;
         _loc4_.y = 53;
         var _loc5_:Label = new Label(Globalization.getString("peakKingFight.9"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc5_.x = 150;
         _loc5_.y = 49;
         addChild(_loc5_);
         _loc6_ = UIManager.getUISkin("split_line");
         _loc6_.x = 7;
         _loc6_.y = 68;
         _loc6_.width = 180;
         addChild(_loc6_);
         this.sp = new UISprite();
         addChild(this.sp);
         this.pageNavigator_btn = new PageNavigatorEnhance();
         this.pageNavigator_btn.init(1,1);
         this.pageNavigator_btn.x = 54;
         this.pageNavigator_btn.y = 261;
         addChild(this.pageNavigator_btn);
         _loc6_ = UIManager.getUISkin("split_line");
         _loc6_.x = 7;
         _loc6_.y = 289;
         _loc6_.width = 180;
         addChild(_loc6_);
         this.myRank = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.myRank.x = 50;
         this.myRank.y = 291;
         addChild(this.myRank);
         this.myPassNum = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.myPassNum.x = 50;
         this.myPassNum.y = 315;
         addChild(this.myPassNum);
         var _loc7_:Label = new Label(Globalization.getString("peakKingFight.23"),TextFormatLib.gold_12px);
         _loc7_.x = 20;
         _loc7_.y = 295;
         _loc7_.width = 190;
         _loc7_.wordWrap = true;
         addChild(_loc7_);
      }
      
      public function showView(param1:Array, param2:int, param3:int) : void
      {
         var _loc8_:RankItem = null;
         var _loc4_:Array = [];
         _loc4_ = param1;
         while(this.sp.numChildren > 0)
         {
            this.sp.removeChildAt(0);
         }
         var _loc5_:int = int(this.pageNavigator_btn.currentPage);
         var _loc6_:int = 0;
         var _loc7_:int = int(param1.length);
         while(_loc6_ < _loc7_)
         {
            if(_loc6_ < _loc4_.length)
            {
               _loc8_ = new RankItem();
               _loc8_.x = -10;
               _loc8_.y = 73 + 18 * (_loc6_ % 10);
               _loc8_.setData(_loc4_[_loc6_]);
               this.sp.addChild(_loc8_);
            }
            _loc6_++;
         }
         this.pageNavigator_btn.init(_loc5_,param3);
         this.pageNavigator_btn.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.changePage_Handler);
         if(this._type == 0)
         {
         }
      }
      
      private function changePage_Handler(param1:PageNavigatorEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CS_TOGET_HALLOFFAMEINFO,{
            "typeId":2,
            "pageNum":this.pageNavigator_btn.currentPage
         });
      }
   }
}

import mmo.ext.filter.FilterLib;
import mmo.ext.font.TextFormatLib;
import mmo.ui.control.UISprite;
import mmo.ui.control.label.Label;

class RankItem extends UISprite
{
   
   public var rank:Label;
   
   public var otherName:Label;
   
   public var passNum:Label;
   
   public var sp:UISprite;
   
   public function RankItem()
   {
      super();
      this.sp = new UISprite();
      addChild(this.sp);
      this.rank = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
      this.rank.x = 30;
      addChild(this.rank);
      this.otherName = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
      this.otherName.x = 77;
      this.sp.addChild(this.otherName);
      this.passNum = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
      this.passNum.x = 167;
      this.passNum.width = 50;
      this.passNum.autoSize = "center";
      addChild(this.passNum);
   }
   
   public function setData(param1:Object) : void
   {
      this.rank.text = String(param1.rank);
      this.otherName.text = param1.uname;
      this.sp.setToolTip(param1.servername);
      this.passNum.text = param1.medal_num;
   }
}
