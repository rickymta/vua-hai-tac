package pushtowerfight.view
{
   import flash.events.MouseEvent;
   import game.events.BaseEvent;
   import game.events.PageNavigatorEvent;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigatorEnhance;
   import mmo.ui.control.tab.TabPane;
   import mx.utils.StringUtil;
   import pushtowerfight.mediator.PushRankListMediator;
   import pushtowerfight.model.DataProxy;
   import pushtowerfight.model.vo.DataVO;
   import util.Globalization;
   import util.dt.DateTime;
   import util.dt.RealTimer;
   import util.dt.RealTimerEvent;
   
   public class RankList extends UISprite
   {
      
      public static const DATAEVENT:String = "DATAEVENT";
      
      public var suitsServer:TabPane;
      
      public var pageNavigator_btn:PageNavigatorEnhance;
      
      public var myRank:Label;
      
      public var myPassNum:Label;
      
      public var sp:UISprite;
      
      public var freshBtn:Button;
      
      public var timesTxt:Label;
      
      private var realTimer:RealTimer;
      
      private var data:DataVO;
      
      private var _type:int;
      
      private var title:Label;
      
      private var _dataProxy:DataProxy;
      
      public function RankList()
      {
         var _loc5_:UISkin = null;
         super();
         this.realTimer = new RealTimer();
         this.realTimer.addEventListener(RealTimerEvent.RealTimer,this.onReturnRealTimer);
         this.realTimer.addEventListener(RealTimerEvent.Complete,this.onRealTimerReturnComplete);
         var _loc1_:UISkin = UIManager.getUISkin("black_bg4");
         _loc1_.setSize(260,360);
         addChild(_loc1_);
         this.title = new Label(Globalization.getString("PushTowerFightTuituPan.17"),TextFormatLib.format_0xFFB932_14px_songti,[FilterLib.glow_0x272727]);
         this.title.x = 90;
         addChild(this.title);
         this.suitsServer = new TabPane([Globalization.getString("PushTowerFightTuituPan.18"),Globalization.getString("PushTowerFightTuituPan.19")],0,70,0,0,UIManager.getMultiUISkin("button2"),0);
         this.suitsServer.Gap = 30;
         this.suitsServer.x = 40;
         this.suitsServer.y = 45;
         addChild(this.suitsServer);
         this.suitsServer.addEventListener(MouseEvent.CLICK,this.suitsServerHandler);
         var _loc2_:Label = new Label(Globalization.getString("PushTowerFightTuituPan.20"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc2_.x = 32;
         _loc2_.y = 49;
         addChild(_loc2_);
         var _loc3_:Label = new Label(Globalization.getString("PushTowerFightTuituPan.21"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc3_.x = 95;
         _loc3_.y = 49;
         addChild(_loc3_);
         var _loc4_:Label = new Label(Globalization.getString("PushTowerFightTuituPan.22"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc4_.x = 185;
         _loc4_.y = 49;
         addChild(_loc4_);
         _loc5_ = UIManager.getUISkin("split_line");
         _loc5_.x = 7;
         _loc5_.y = 68;
         _loc5_.width = 236;
         addChild(_loc5_);
         this.sp = new UISprite();
         addChild(this.sp);
         this.pageNavigator_btn = new PageNavigatorEnhance();
         this.pageNavigator_btn.init(1,1);
         this.pageNavigator_btn.x = 74;
         this.pageNavigator_btn.y = 261;
         addChild(this.pageNavigator_btn);
         _loc5_ = UIManager.getUISkin("split_line");
         _loc5_.x = 7;
         _loc5_.y = 289;
         _loc5_.width = 236;
         addChild(_loc5_);
         var _loc6_:Label = new Label("",TextFormatLib.format_0xFF0000_12px,[FilterLib.glow_0x272727]);
         _loc6_.x = 2;
         _loc6_.y = 294;
         _loc6_.text = Globalization.getString("PushTowerFightTuituPan.23");
         addChild(_loc6_);
         this.myRank = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.myRank.x = 70;
         this.myRank.y = 311;
         addChild(this.myRank);
         this.myPassNum = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.myPassNum.x = 70;
         this.myPassNum.y = 335;
         addChild(this.myPassNum);
         this.freshBtn = new Button(Globalization.getString("PushTowerFightTuituPan.50"),TextFormatLib.format_0xFFB932_12px_songti,70,UIManager.getMultiUISkin("button_big"));
         this.freshBtn.x = 20;
         this.freshBtn.y = 370;
         addChild(this.freshBtn);
         this.timesTxt = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.timesTxt.x = 94;
         this.timesTxt.y = 373;
         this.timesTxt.visible = false;
         addChild(this.timesTxt);
         AppFacade.instance.registerMediator(new PushRankListMediator(this));
      }
      
      private function onRealTimerReturnComplete(param1:RealTimerEvent) : void
      {
         this.realTimer.reset();
         this.timesTxt.visible = false;
         this.freshBtn.enabled = true;
      }
      
      private function onReturnRealTimer(param1:RealTimerEvent) : void
      {
         this.timesTxt.text = DateTime.getYYMMSSText(this.realTimer.residueTime);
      }
      
      public function setBtn() : void
      {
         var _loc1_:XML = XmlManager.tuitu.children()[0];
         this.start(_loc1_.@renovate_cd * 1000);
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
         this.showView(this.data,_loc2_);
      }
      
      public function showView(param1:DataVO, param2:int) : void
      {
         var _loc3_:int = 0;
         var _loc4_:RankItem = null;
         this.data = param1;
         this._type = param2;
         this.suitsServer.selectedIndex = param2;
         while(this.sp.numChildren > 0)
         {
            this.sp.removeChildAt(0);
         }
         if(param1.top[param2])
         {
            _loc3_ = 0;
            while(_loc3_ < param1.top[param2].length)
            {
               _loc4_ = new RankItem();
               _loc4_.x = 10;
               _loc4_.y = 73 + 18 * _loc3_;
               _loc4_.setData(param1.top[param2][_loc3_]);
               this.sp.addChild(_loc4_);
               _loc3_++;
            }
         }
         this.pageNavigator_btn.init(param1.topCurrentPage[param2],param1.topTotalPages[param2]);
         this.pageNavigator_btn.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.changePage_Handler);
         if(this.suitsServer.selectedIndex == 0)
         {
            this.myRank.text = StringUtil.substitute(Globalization.getString("PushTowerFightTuituPan.48"),param1.myTop[0]);
         }
         else
         {
            this.myRank.text = StringUtil.substitute(Globalization.getString("PushTowerFightTuituPan.54"),param1.myTop[1]);
         }
         this.myPassNum.text = StringUtil.substitute(Globalization.getString("PushTowerFightTuituPan.49"),param1.myClearances);
      }
      
      private function changePage_Handler(param1:PageNavigatorEvent) : void
      {
         this.data.topCurrentPage[this._type] = this.pageNavigator_btn.currentPage;
         dispatchEvent(new BaseEvent(RankList.DATAEVENT,{
            "page":this.pageNavigator_btn.currentPage,
            "type":this._type
         }));
      }
   }
}

