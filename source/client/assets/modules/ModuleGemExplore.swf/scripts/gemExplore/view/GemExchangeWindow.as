package gemExplore.view
{
   import com.greensock.TweenLite;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import gemExplore.exploreData.ExploreData;
   import gemExplore.mediator.GemExchangeMediator;
   import gemExplore.view.ui.EightGemExchangeUI;
   import gemExplore.view.ui.GemExchangeBottomBase;
   import gemExplore.view.ui.SevenGemExchangeUI;
   import gemExplore.view.ui.SixGemExchangeUI;
   import gemExplore.view.ui.component.ExchangeSlot;
   import mmo.Core;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.tab.TabPane;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.ui.event.TabEvent;
   import util.Globalization;
   
   public class GemExchangeWindow extends PopUpWindow
   {
      
      private static const EXCHANGE_NUM:uint = 8;
      
      public static const EXCHANGE_GEM_COMPLETE:String = "EXCHANGE_GEM_COMPLETE";
      
      private var _fuseSwf:MovieClip;
      
      private var _combineSwf1:MovieClip;
      
      private var _combineSwf2:MovieClip;
      
      public var exchangeTab:TabPane;
      
      private var _gemLayer:Sprite;
      
      private var _gemArr:Array = [];
      
      public var sixGemExchangeUI:SixGemExchangeUI;
      
      public var sevenGemExchangeUI:SevenGemExchangeUI;
      
      public var eightGemExchangeUI:EightGemExchangeUI;
      
      public var curExchangeUI:GemExchangeBottomBase;
      
      public function GemExchangeWindow()
      {
         super(503,458);
         this.setTitleImageData(UIManager.getUISkin("title_exchangeGem").bitmapData);
         this.initUI();
         this._fuseSwf = AssetManager.getMc("FuseGem");
         this._fuseSwf.x = 70;
         this._fuseSwf.y = 295;
         this._fuseSwf.stop();
         this._combineSwf1 = AssetManager.getMc("CombineGem1");
         this._combineSwf1.x = 210;
         this._combineSwf1.y = 300;
         this._combineSwf1.stop();
         this._combineSwf2 = AssetManager.getMc("CombineGem2");
         this._combineSwf2.x = 210;
         this._combineSwf2.y = 300;
         this._combineSwf2.stop();
         this._combineSwf2.alpha = 0;
         AppFacade.instance.registerMediator(new GemExchangeMediator(this));
      }
      
      private function initUI() : void
      {
         var _loc6_:ExchangeSlot = null;
         var _loc1_:UISkin = UIManager.getUISkin("exchangeBg");
         pane.addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("group_bg");
         _loc2_.setSize(480,250);
         _loc2_.y = 135;
         pane.addChild(_loc2_);
         var _loc3_:UISkin = UIManager.getUISkin("tab_bg");
         _loc3_.width = 320;
         _loc3_.x = 12;
         _loc3_.y = 180;
         this.addChild(_loc3_);
         this.exchangeTab = new TabPane([Globalization.getString("explore.102"),Globalization.getString("explore.103"),Globalization.getString("explore.118")],0,66);
         this.exchangeTab.x = 12;
         this.exchangeTab.y = 197;
         this.addChild(this.exchangeTab);
         this.exchangeTab.addEventListener(TabEvent.Tab_IndexChange,this.onExchangeTabChange);
         var _loc4_:UISkin = UIManager.getUISkin("train_bg");
         _loc4_.x = 12;
         _loc4_.y = 203;
         _loc4_.setSize(462,58);
         this.addChild(_loc4_);
         this._gemLayer = new Sprite();
         this._gemLayer.x = 20;
         this._gemLayer.y = _loc4_.y + 6;
         this.addChild(this._gemLayer);
         var _loc5_:int = 0;
         while(_loc5_ < EXCHANGE_NUM)
         {
            _loc6_ = new ExchangeSlot();
            this._gemArr.push(_loc6_);
            _loc6_.addEventListener(MouseEvent.CLICK,this.onTargetGemClick);
            _loc5_++;
         }
         this.sixGemExchangeUI = new SixGemExchangeUI();
         this.sixGemExchangeUI.x = 6;
         this.sixGemExchangeUI.y = 232;
         pane.addChild(this.sixGemExchangeUI);
         this.sixGemExchangeUI.visible = false;
         this.sevenGemExchangeUI = new SevenGemExchangeUI();
         this.sevenGemExchangeUI.x = 6;
         this.sevenGemExchangeUI.y = 232;
         pane.addChild(this.sevenGemExchangeUI);
         this.sevenGemExchangeUI.visible = false;
         this.eightGemExchangeUI = new EightGemExchangeUI();
         this.eightGemExchangeUI.x = 6;
         this.eightGemExchangeUI.y = 232;
         pane.addChild(this.eightGemExchangeUI);
         this.eightGemExchangeUI.visible = false;
      }
      
      private function onExchangeTabChange(param1:Event) : void
      {
         var _loc2_:Array = null;
         if(this.exchangeTab.selectedIndex == 0)
         {
            _loc2_ = ExploreData.instance.getExchangedGemByLevel(6);
            this.curExchangeUI = this.sixGemExchangeUI;
            this.sixGemExchangeUI.visible = true;
            this.sevenGemExchangeUI.visible = false;
            this.eightGemExchangeUI.visible = false;
         }
         else if(this.exchangeTab.selectedIndex == 1)
         {
            _loc2_ = ExploreData.instance.getExchangedGemByLevel(7);
            this.curExchangeUI = this.sevenGemExchangeUI;
            this.sixGemExchangeUI.visible = false;
            this.sevenGemExchangeUI.visible = true;
            this.eightGemExchangeUI.visible = false;
         }
         else if(this.exchangeTab.selectedIndex == 2)
         {
            _loc2_ = ExploreData.instance.getExchangedGemByLevel(8);
            this.curExchangeUI = this.eightGemExchangeUI;
            this.sevenGemExchangeUI.visible = false;
            this.sixGemExchangeUI.visible = false;
            this.eightGemExchangeUI.visible = true;
         }
         this.curExchangeUI.setDefaultUI();
         this.updateExchangeGem(_loc2_);
         this.curExchangeUI.updateData();
      }
      
      private function updateExchangeGem(param1:Array) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Object = null;
         var _loc4_:int = 0;
         var _loc5_:ExchangeSlot = null;
         var _loc6_:int = 0;
         var _loc7_:Object = null;
         if(param1 != null && param1.length != 0)
         {
            _loc2_ = int(param1.length);
            _loc4_ = int(472 / _loc2_) - 3;
            _loc6_ = 0;
            while(_loc6_ < EXCHANGE_NUM)
            {
               _loc3_ = param1[_loc6_];
               _loc5_ = this._gemArr[_loc6_];
               _loc5_.clear();
               if(_loc3_ == null)
               {
                  _loc5_.parent && _loc5_.parent.removeChild(_loc5_);
               }
               else
               {
                  _loc5_.x = _loc6_ * _loc4_;
                  _loc5_.setData(_loc3_.tempId,_loc3_.level,_loc3_.num,_loc3_.needPoint,_loc3_.needGemIdArr,_loc3_.needGemLevel,_loc3_.needGemCream);
                  this._gemLayer.addChild(_loc5_);
               }
               _loc6_++;
            }
            this._gemLayer.x = 480 - this._gemLayer.width >> 1;
            _loc7_ = param1[0];
            this.curExchangeUI.targetGem.setData(_loc7_.tempId,_loc7_.level,_loc7_.num,_loc7_.needPoint,_loc7_.needGemIdArr,_loc7_.needGemLevel,_loc7_.needGemCream);
            this.curExchangeUI.exchangeSlotView(_loc7_.num);
         }
      }
      
      private function onTargetGemClick(param1:MouseEvent) : void
      {
         var _loc2_:ExchangeSlot = ExchangeSlot(param1.target.parent.parent);
         this.curExchangeUI.targetGem.setData(_loc2_.tempId,_loc2_.level,_loc2_.num,_loc2_.needPoint,_loc2_.needGemIdArr,_loc2_.needGemLevel,_loc2_.needGemCream);
         this.curExchangeUI.exchangeSlotView(this.curExchangeUI.targetGem.num);
         this.curExchangeUI.updateData();
      }
      
      public function setDefaultTab() : void
      {
         this.exchangeTab.selectedIndex = 2;
      }
      
      public function playEffect() : void
      {
         pane.addChild(this._fuseSwf);
         this._fuseSwf.gotoAndPlay(1);
         this._fuseSwf.addFrameScript(20,this.fuseExplode);
      }
      
      private function fuseExplode() : void
      {
         this.curExchangeUI.resetBeExchangeSlot();
         pane.addChild(this._combineSwf2);
         pane.addChild(this._combineSwf1);
         this._combineSwf1.gotoAndPlay(1);
         this._combineSwf1.addFrameScript(20,this.combineExplode,this._combineSwf1.totalFrames - 1,this.combineComplete);
         this._combineSwf2.gotoAndPlay(1);
         TweenLite.to(this._combineSwf2,0.5,{"alpha":1});
      }
      
      private function combineExplode() : void
      {
         var _loc1_:int = this.curExchangeUI.targetGem.tempId;
         var _loc2_:Point = this.curExchangeUI.targetGem.localToGlobal(new Point(0,0));
         AppFacade.instance.sendNotification(NoticeConst.ITEM_EFFECT_CHIP,{
            "itemInfo":[{
               "tempId":_loc1_,
               "point":_loc2_
            }],
            "bagPoint":new Point(Core.stgW - 100,2)
         });
         TweenLite.to(this._combineSwf2,0.5,{"alpha":0});
      }
      
      private function combineComplete() : void
      {
         this._combineSwf1.parent && this._combineSwf1.parent.removeChild(this._combineSwf1);
         this._combineSwf1.stop();
         this._combineSwf2.parent && this._combineSwf2.parent.removeChild(this._combineSwf2);
         this._combineSwf2.stop();
      }
      
      override public function show(param1:Object) : void
      {
         this.x = 218;
         this.y = 104;
      }
      
      override public function close() : void
      {
         super.close();
         if(PopUpCenter.containsWin(ModuleName.module_backPack))
         {
            AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_backPack,ModuleParams.act_Close));
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(GemExchangeMediator.NAME);
      }
   }
}

