package scorechangegoods.view
{
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.ClassFactory;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.list.List;
   import mmo.ui.control.list.TileList;
   import mmo.ui.control.page.PageNavigatorEnhance;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.window.PopUpWindow;
   import scorechangegoods.commands.ChangeGoodsCommand;
   import scorechangegoods.mediator.ScoreChangeGoodsMediator;
   import scorechangegoods.proxy.ChangeGoodsProxy;
   import util.Globalization;
   
   public class ScoreChangeGoodsModule extends PopUpWindow
   {
      
      public var jifenList:DisplayObject;
      
      public var shopList:DisplayObject;
      
      public var scoreUic:Label;
      
      public var page:PageNavigatorEnhance;
      
      private var bg1:UISkin;
      
      public var bg2:UISkin;
      
      public var bg3:UISkin;
      
      private var bg4:UISkin;
      
      private var skin1:UISkin;
      
      private var skin2:UISkin;
      
      public var timeLabel:Label;
      
      public var introLabel:Label;
      
      private var sc:ScrollPane;
      
      private var testBg:UISkin;
      
      public var downArea:Sprite;
      
      private const gpname:String = "ScoreChangeGoodsModuleShopTabBtns";
      
      public const tabBtns:Array = [];
      
      public function ScoreChangeGoodsModule()
      {
         var _loc4_:String = null;
         var _loc5_:String = null;
         var _loc6_:ScoreChangeGoodsMouseTabButton = null;
         super(620,512);
         this.setTitleImageData(UIManager.getUISkin("ChangeGoodsIcon").bitmapData,-20);
         this.isLive = false;
         this.bg1 = addChild(UIManager.getUISkin("pane_bg_light")) as UISkin;
         this.bg1.x = 10;
         this.bg1.y = 30;
         this.bg1.setSize(594,122);
         this.bg2 = addChild(UIManager.getUISkin("pane_bg_light")) as UISkin;
         this.bg2.x = 10;
         this.bg2.y = 155;
         this.bg2.setSize(594,352);
         this.bg3 = addChild(UIManager.getUISkin("descBorder")) as UISkin;
         this.bg3.x = 20;
         this.bg3.y = 163;
         this.bg3.setSize(574,76);
         this.timeLabel = addChild(new Label("",TextFormatLib.format_0x00a8ff_12px)) as Label;
         this.timeLabel.x = 145;
         this.timeLabel.y = 80;
         this.introLabel = addChild(new Label("",TextFormatLib.format_0xffed89_12px)) as Label;
         this.introLabel.x = 55;
         this.introLabel.y = 100;
         this.introLabel.wordWrap = true;
         this.introLabel.width = 500;
         this.introLabel.height = 40;
         this.jifenList = new TileList(185,22,new ClassFactory(ChangeGoodsJifenListItem),3);
         this.sc = addChild(new ScrollPane(185 * 3,22 * 3)) as ScrollPane;
         this.sc.addToPane(this.jifenList);
         this.sc.x = 30;
         this.sc.y = 165;
         addChild(this.sc);
         this.skin1 = addChild(UIManager.getUISkin("ChangeGoods1")) as UISkin;
         this.skin1.x = 200;
         this.skin1.y = 45;
         addChild(this.downArea = new Sprite());
         this.downArea.y = 270;
         this.skin2 = this.downArea.addChild(UIManager.getUISkin("ChangeGoods2")) as UISkin;
         this.skin2.x = 240;
         this.skin2.y = 0;
         this.scoreUic = this.downArea.addChild(new Label("",TextFormatLib.format_0x00FF00_16px)) as Label;
         this.scoreUic.x = 340;
         this.scoreUic.y = 1;
         var _loc1_:XML = XmlManager.jieri_shop.elements()[0];
         var _loc2_:Array = _loc1_.@typename.toString().split(",");
         _loc2_.unshift("0|" + Globalization.getString("chat.30"));
         var _loc3_:int = 30;
         for each(_loc4_ in _loc2_)
         {
            _loc5_ = _loc4_.split("|")[1];
            _loc6_ = new ScoreChangeGoodsMouseTabButton(_loc5_,false,false,UIManager.getMultiUISkin("tab_up"),this.gpname);
            _loc6_.width = _loc5_.length * 30;
            _loc6_.height = 25;
            _loc6_.offsetY = 5;
            this.downArea.addChild(_loc6_);
            _loc6_.x = _loc3_;
            _loc6_.y = 25;
            _loc6_.para = int(_loc4_.split("|")[0]);
            this.tabBtns.push(_loc6_);
            _loc3_ += _loc6_.width + 5;
         }
         this.bg4 = this.downArea.addChild(UIManager.getUISkin("annouce_bg")) as UISkin;
         this.bg4.x = 20;
         this.bg4.y = 50;
         this.bg4.setSize(574,220);
         this.shopList = this.downArea.addChild(new TileList(140,65,new ClassFactory(ChangeGoodsShopListItem),4));
         (this.shopList as List).canFouces = false;
         (this.shopList as List).canSelected = false;
         this.shopList.x = 30;
         this.shopList.y = 65;
         this.page = new PageNavigatorEnhance();
         this.page.x = 260;
         this.page.y = 275;
         this.downArea.addChild(this.page);
         this.regPureMVC();
      }
      
      override public function show(param1:Object) : void
      {
      }
      
      private function regPureMVC() : void
      {
         var _loc1_:AppFacade = AppFacade.instance;
         _loc1_.registerMediator(new ScoreChangeGoodsMediator(ScoreChangeGoodsMediator.NAME,this));
         _loc1_.registerProxy(new ChangeGoodsProxy(ChangeGoodsProxy.NAME));
         _loc1_.registerMultiCommand(ChangeGoodsCommand,NoticeConst.CS_CHANGE_GOODS_GET,NoticeConst.CS_CHANGE_GOODS_BUY);
      }
      
      private function removePureMVC() : void
      {
         var _loc1_:AppFacade = AppFacade.instance;
         _loc1_.removeMediator(ScoreChangeGoodsMediator.NAME);
         _loc1_.removeProxy(ChangeGoodsProxy.NAME);
         _loc1_.removeMultiCommand(ChangeGoodsCommand,NoticeConst.CS_CHANGE_GOODS_GET,NoticeConst.CS_CHANGE_GOODS_BUY);
      }
      
      override public function dispose() : void
      {
         this.removePureMVC();
         super.dispose();
      }
   }
}

