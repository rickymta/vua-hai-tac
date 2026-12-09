package expeditionWord.view
{
   import flash.events.MouseEvent;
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
   import mmo.ui.control.tab.TabPane;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.dt.DateTime;
   import util.dt.RealTimer;
   import util.dt.RealTimerEvent;
   
   public class ExpeditionWordRankList extends UISprite
   {
      
      public var suitsServer:TabPane;
      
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
      
      public function ExpeditionWordRankList()
      {
         var _loc5_:UISkin = null;
         super();
         this.realTimer = new RealTimer();
         this.realTimer.addEventListener(RealTimerEvent.RealTimer,this.onReturnRealTimer);
         this.realTimer.addEventListener(RealTimerEvent.Complete,this.onRealTimerReturnComplete);
         var _loc1_:UISkin = UIManager.getUISkin("black_bg4");
         _loc1_.setSize(210,340);
         addChild(_loc1_);
         this.title = new Label(Globalization.getString("expeditionWorld.25"),TextFormatLib.format_0xFFB932_14px_songti,[FilterLib.glow_0x272727]);
         this.title.x = 84;
         addChild(this.title);
         this.suitsServer = new TabPane([Globalization.getString("PushTowerFightTuituPan.18"),Globalization.getString("PushTowerFightTuituPan.19")],0,70,0,0,UIManager.getMultiUISkin("button2"),0);
         this.suitsServer.Gap = 30;
         this.suitsServer.x = 20;
         this.suitsServer.y = 45;
         addChild(this.suitsServer);
         this.suitsServer.addEventListener(MouseEvent.CLICK,this.suitsServerHandler);
         var _loc2_:Label = new Label(Globalization.getString("PushTowerFightTuituPan.20"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc2_.x = 12;
         _loc2_.y = 49;
         addChild(_loc2_);
         var _loc3_:Label = new Label(Globalization.getString("PushTowerFightTuituPan.21"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc3_.x = 75;
         _loc3_.y = 49;
         addChild(_loc3_);
         var _loc4_:Label = new Label(Globalization.getString("expeditionWorld.26"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc4_.x = 165;
         _loc4_.y = 49;
         addChild(_loc4_);
         _loc5_ = UIManager.getUISkin("split_line");
         _loc5_.x = 7;
         _loc5_.y = 68;
         _loc5_.width = 180;
         addChild(_loc5_);
         this.sp = new UISprite();
         addChild(this.sp);
         this.pageNavigator_btn = new PageNavigatorEnhance();
         this.pageNavigator_btn.init(1,1);
         this.pageNavigator_btn.x = 54;
         this.pageNavigator_btn.y = 261;
         addChild(this.pageNavigator_btn);
         _loc5_ = UIManager.getUISkin("split_line");
         _loc5_.x = 7;
         _loc5_.y = 289;
         _loc5_.width = 180;
         addChild(_loc5_);
         this.myRank = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.myRank.x = 50;
         this.myRank.y = 291;
         addChild(this.myRank);
         this.myPassNum = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.myPassNum.x = 50;
         this.myPassNum.y = 315;
         addChild(this.myPassNum);
         this.freshBtn = new Button(Globalization.getString("PushTowerFightTuituPan.50"),TextFormatLib.format_0xFFB932_12px_songti,70,UIManager.getMultiUISkin("button_big"));
         this.freshBtn.x = 72;
         this.freshBtn.y = 363;
         addChild(this.freshBtn);
         this.freshBtn.addEventListener(MouseEvent.CLICK,this.freshBtnHandler);
         this.timesTxt = new Label("",TextFormatLib.format_0xFF0000_12px,[FilterLib.glow_0x272727]);
         this.timesTxt.x = 74;
         this.timesTxt.y = 344;
         this.timesTxt.visible = false;
         addChild(this.timesTxt);
      }
      
      private function freshBtnHandler(param1:MouseEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CS_STRENGTH_WORLD_REFRESHLIST);
         this.start(4000);
         this.freshBtn.enabled = false;
         this.timesTxt.visible = true;
      }
      
      public function start(param1:int) : void
      {
         this.realTimer.reset();
         this.realTimer.totalTime = param1;
         this.realTimer.start();
      }
      
      private function suitsServerHandler(param1:MouseEvent) : void
      {
         var _loc2_:int = int(this.suitsServer.selectedIndex);
         this.pageNavigator_btn.currentPage = 1;
         this.showView(this._data,_loc2_);
      }
      
      private function onReturnRealTimer(param1:RealTimerEvent) : void
      {
         this.timesTxt.text = DateTime.getYYMMSSText(this.realTimer.residueTime);
      }
      
      private function onRealTimerReturnComplete(param1:RealTimerEvent) : void
      {
         this.realTimer.reset();
         this.timesTxt.visible = false;
         this.freshBtn.enabled = true;
      }
      
      public function showView(param1:Object, param2:int = 0) : void
      {
         var _loc3_:Array = null;
         var _loc7_:RankItem = null;
         this._data = param1;
         this._type = param2;
         _loc3_ = [];
         if(param2 == 0)
         {
            _loc3_ = param1.all;
         }
         else
         {
            _loc3_ = param1.local;
         }
         this.suitsServer.selectedIndex = this._type;
         while(this.sp.numChildren > 0)
         {
            this.sp.removeChildAt(0);
         }
         var _loc4_:int = int(this.pageNavigator_btn.currentPage);
         var _loc5_:int = (_loc4_ - 1) * 10;
         var _loc6_:int = _loc4_ * 10;
         while(_loc5_ < _loc6_)
         {
            if(_loc5_ < _loc3_.length)
            {
               _loc7_ = new RankItem();
               _loc7_.x = -10;
               _loc7_.y = 73 + 18 * (_loc5_ % 10);
               _loc7_.setData(_loc3_[_loc5_],_loc5_);
               this.sp.addChild(_loc7_);
            }
            _loc5_++;
         }
         this.pageNavigator_btn.init(_loc4_,Math.ceil(_loc3_.length / 10));
         this.pageNavigator_btn.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.changePage_Handler);
         if(this._type == 0)
         {
            this.myRank.text = StringUtil.substitute(Globalization.getString("expeditionWorld.27"),param1.myAll.rank);
            this.myPassNum.text = StringUtil.substitute(Globalization.getString("expeditionWorld.29"),param1.myAll.num);
         }
         else
         {
            this.myRank.text = StringUtil.substitute(Globalization.getString("expeditionWorld.28"),param1.myLocal.rank);
            this.myPassNum.text = StringUtil.substitute(Globalization.getString("expeditionWorld.29"),param1.myLocal.num);
         }
      }
      
      private function changePage_Handler(param1:PageNavigatorEvent) : void
      {
         this.showView(this._data,this._type);
      }
   }
}

