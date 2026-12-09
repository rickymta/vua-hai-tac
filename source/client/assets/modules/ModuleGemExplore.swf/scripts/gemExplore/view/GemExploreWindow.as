package gemExplore.view
{
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.data.MainData;
   import game.items.ItemManager;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.manager.UrlManager;
   import game.modules.PackPassWordLock.view.PackPassWordLockDataManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.IModulePart;
   import gemExplore.event.GemExploreEvent;
   import gemExplore.mediator.GemExploreMediator;
   import gemExplore.util.ExploreUtil;
   import gemExplore.view.ui.ExploreGemMainUI;
   import gemExplore.view.ui.component.ExploreScene;
   import gemExplore.view.ui.component.GemReward;
   import mmo.ext.filter.FilterLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.TextButton;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotItem;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class GemExploreWindow extends UISprite implements IModulePart
   {
      
      public var saleItemPointArr:Array = [];
      
      public var onceSaleId:Array = [];
      
      public var onceSalePos:Array = [];
      
      public var autoPickId:Array = [];
      
      public var autoPickPos:Array = [];
      
      private var _scenesInfoArr:Array = [];
      
      public var exploreMainUI:ExploreGemMainUI;
      
      public var showHandler:Function;
      
      public var closeHandler:Function;
      
      public var itemsSlotArr:Array;
      
      public var scenesArr:Array;
      
      public var isAutoExplore:Boolean = false;
      
      public var topSpeedWin:ExploreTopSpeedWindow;
      
      public function GemExploreWindow()
      {
         super();
         this.isLive = true;
         this.initSceneInfo();
         AppFacade.instance.registerMediator(new GemExploreMediator(this));
      }
      
      public function show(param1:Object) : void
      {
         this.showHandler(param1);
      }
      
      public function close() : void
      {
         this.closeHandler && this.closeHandler();
         AppFacade.instance.sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,this);
      }
      
      private function initSceneInfo() : void
      {
         this.exploreMainUI = new ExploreGemMainUI();
         this.addChild(this.exploreMainUI);
         this.itemsSlotArr = this.exploreMainUI.itemsSlotArr;
         this.scenesArr = this.exploreMainUI.exploreSceneArr;
      }
      
      public function setExploreScene(param1:Array) : void
      {
         var _loc2_:int = 0;
         var _loc3_:ExploreScene = null;
         var _loc4_:Object = null;
         var _loc5_:int = 0;
         if(param1 != null)
         {
            _loc2_ = int(param1.length);
            _loc5_ = 0;
            while(_loc5_ < ExploreGemMainUI.SCENE_MAX)
            {
               _loc3_ = this.scenesArr[_loc5_];
               _loc4_ = param1[_loc5_];
               _loc3_.sceneSwf.gotoAndStop(1);
               if(_loc5_ < _loc2_)
               {
                  _loc3_.setData(UrlManager.getGemExploreUrl(_loc4_.icon),_loc4_.name,_loc4_.spend);
               }
               else
               {
                  _loc3_.removeData(false);
               }
               _loc5_++;
            }
         }
      }
      
      public function setSpeedState(param1:int) : void
      {
         this.exploreMainUI.exLabel.text = String(MainData.getInstance().userData.gem_exp);
         if(param1 >= ExploreTopSpeedWindow.TOPSPEEDEXPLORE_NEEDLEVEL)
         {
            this.exploreMainUI.topSpeedBtnContainer.unSetToolTip();
            this.exploreMainUI.topSpeedBtn.enabled = true;
         }
         else
         {
            this.exploreMainUI.topSpeedBtnContainer.setToolTip(StringUtil.substitute(Globalization.getString("explore.51"),ExploreTopSpeedWindow.TOPSPEEDEXPLORE_NEEDLEVEL));
            this.exploreMainUI.topSpeedBtn.enabled = false;
         }
      }
      
      public function updateGemIntegral(param1:Number, param2:Number) : void
      {
         this.exploreMainUI.gemIntegral.text = String(param1);
         this.exploreMainUI.gemCream.text = String(param2);
      }
      
      public function setAutoBtnView(param1:Boolean) : void
      {
         this.exploreMainUI.setBtnStatus(this.exploreMainUI.autoExploreBtn,param1);
         if(!param1)
         {
            this.exploreMainUI.autoExploreBtn.setToolTip(Globalization.getString("explore.25"));
            return;
         }
         this.exploreMainUI.autoExploreBtn.addEventListener(MouseEvent.CLICK,this.onExploreAllHandler);
      }
      
      public function setFreeLabel(param1:int) : void
      {
         this.exploreMainUI.freeLabel.text = StringUtil.substitute(Globalization.getString("explore.23"),param1);
      }
      
      private function resetGemBar() : void
      {
         var _loc1_:GemReward = null;
         this.onceSaleId.length = 0;
         this.onceSalePos.length = 0;
         this.saleItemPointArr.length = 0;
         this.autoPickId.length = 0;
         this.autoPickPos.length = 0;
         for each(_loc1_ in this.itemsSlotArr)
         {
            _loc1_.visible = false;
            _loc1_.slot.clearInfo();
            _loc1_.itemId = 0;
            _loc1_.slot.removeEventListener(MouseEvent.CLICK,this.onSlotClickHandler);
         }
         this.exploreMainUI.setBtnStatus(this.exploreMainUI.onceGetBtn,false);
         this.exploreMainUI.setBtnStatus(this.exploreMainUI.onceSaleBtn,false);
         this.exploreMainUI.wormTips.visible = false;
      }
      
      public function updateGemInfo(param1:Array, param2:Array, param3:Boolean = false, param4:Boolean = false) : void
      {
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:GemReward = null;
         var _loc8_:Object = null;
         var _loc9_:TextButton = null;
         var _loc10_:Slot = null;
         var _loc11_:Item = null;
         var _loc12_:SlotItem = null;
         var _loc13_:Icon = null;
         var _loc14_:String = null;
         var _loc15_:int = 0;
         var _loc16_:int = 0;
         var _loc17_:int = 0;
         if(!param3 && !param4)
         {
            return;
         }
         this.resetGemBar();
         if(param1 != null)
         {
            _loc5_ = int(param1.length);
            _loc6_ = 0;
            while(_loc6_ < _loc5_)
            {
               _loc7_ = this.itemsSlotArr[_loc6_];
               _loc8_ = param1[_loc6_];
               _loc7_.visible = true;
               _loc9_ = _loc7_.saleText;
               _loc7_.itemId = _loc8_.item_id;
               _loc10_ = _loc7_.slot;
               _loc11_ = ItemManager.getInstance().getItemInstanceByID(_loc8_.item_id);
               if(_loc11_ == null)
               {
                  _loc11_ = ItemFactory.creatItem(_loc8_);
               }
               _loc12_ = new SlotItem();
               _loc12_.item = _loc11_;
               _loc10_.setItem(_loc12_);
               if(!ExploreUtil.isRubbishGem(_loc8_.item_template_id))
               {
                  _loc10_.addEventListener(MouseEvent.CLICK,this.onSlotClickHandler);
               }
               _loc13_ = _loc7_.itemIcon;
               _loc14_ = ItemManager.getInstance().getItemTemplate(_loc8_.item_template_id).itemSmall;
               _loc13_.setData("bitmaps/" + _loc14_);
               _loc9_.addEventListener(MouseEvent.CLICK,this.onSaleTextHandler);
               if(param2.indexOf(_loc8_.item_template_id) != -1)
               {
                  _loc15_ = int(_loc8_.item_id);
                  _loc16_ = _loc6_;
                  this.onceSaleId.push(_loc15_);
                  this.onceSalePos.push(_loc6_);
               }
               else
               {
                  _loc17_ = int(ItemManager.getInstance().getItemInstanceByID(_loc8_.item_id).quality);
                  if(_loc17_ < 5)
                  {
                     this.autoPickId.push(_loc8_.item_id);
                     this.autoPickPos.push(_loc6_);
                  }
               }
               this.saleItemPointArr.push(_loc7_.localToGlobal(new Point(0,0)));
               this.exploreMainUI.setBtnStatus(this.exploreMainUI.onceGetBtn,true);
               this.exploreMainUI.onceGetBtn.addEventListener(MouseEvent.CLICK,this.onGetAllHandler);
               _loc6_++;
            }
            if(param2.length > 0)
            {
               this.exploreMainUI.setBtnStatus(this.exploreMainUI.onceSaleBtn,true);
               this.exploreMainUI.onceSaleBtn.addEventListener(MouseEvent.CLICK,this.onSaleAllHandler);
            }
            this.exploreMainUI.wormTips.visible = _loc5_ >= this.itemsSlotArr.length ? true : false;
         }
      }
      
      public function setSceneStatus(param1:Array) : void
      {
         var _loc2_:int = 0;
         var _loc3_:ExploreScene = null;
         var _loc4_:int = 0;
         if(param1 != null)
         {
            _loc2_ = int(param1.length);
            _loc4_ = 0;
            while(_loc4_ < _loc2_)
            {
               _loc3_ = this.scenesArr[_loc4_];
               if(param1[_loc4_] != 0)
               {
                  _loc3_.sceneImg.filters = [];
                  _loc3_.sceneImg.mouseEnabled = true;
                  _loc3_.sceneImg.buttonMode = true;
                  _loc3_.sceneImg.setToolTip(StringUtil.substitute(Globalization.getString("explore.24"),_loc3_.sceneName,_loc3_.spend),UISprite.LEFT_TOP);
                  _loc3_.sceneImg.addEventListener(MouseEvent.CLICK,this.exploreHandler);
                  _loc3_.addChild(_loc3_.sceneImg);
                  _loc3_.addChild(_loc3_.sceneSwf);
                  _loc3_.sceneSwf.play();
               }
               else
               {
                  _loc3_.sceneImg.filters = [FilterLib.enbaleFilter];
                  _loc3_.sceneImg.buttonMode = false;
                  _loc3_.sceneImg.mouseEnabled = false;
                  _loc3_.sceneImg.removeEventListener(MouseEvent.CLICK,this.exploreHandler);
                  _loc3_.sceneSwf.parent && _loc3_.sceneSwf.parent.removeChild(_loc3_.sceneSwf);
                  _loc3_.sceneSwf.gotoAndStop(1);
               }
               _loc4_++;
            }
         }
      }
      
      public function setGoldExplore(param1:Boolean, param2:Array, param3:int) : void
      {
         var _loc4_:int = 0;
         if(param2.length == 0)
         {
            if(!param1)
            {
               this.exploreMainUI.goldExploreBtn.visible = false;
            }
            else
            {
               this.exploreMainUI.goldExploreBtn.visible = true;
               this.exploreMainUI.setBtnStatus(this.exploreMainUI.goldExploreBtn,false);
               this.exploreMainUI.goldExploreBtn.x = this.scenesArr[3].x + 4;
               this.exploreMainUI.goldExploreBtn.setToolTip(Globalization.getString("explore.26"));
            }
         }
         else
         {
            this.exploreMainUI.setBtnStatus(this.exploreMainUI.goldExploreBtn,true);
            this.exploreMainUI.goldExploreBtn.addEventListener(MouseEvent.CLICK,this.goldExploreHandler);
            _loc4_ = 0;
            while(_loc4_ < this.scenesArr.length)
            {
               if(this.scenesArr[_loc4_].id == param2[0])
               {
                  this.exploreMainUI.goldExploreBtn.x = this.scenesArr[_loc4_].x + 102;
                  break;
               }
               _loc4_++;
            }
            this.exploreMainUI.goldExploreBtn.visible = param3 == 0 ? true : false;
            this.exploreMainUI.goldExploreBtn.setToolTip(Globalization.getString("explore.27"));
         }
      }
      
      public function getScenePoint(param1:int) : Point
      {
         var _loc2_:Icon = this.scenesArr[param1].sceneImg as Icon;
         return _loc2_.localToGlobal(new Point(0,0));
      }
      
      public function setAutoImg() : void
      {
         this.exploreMainUI.autoExploreImg.visible = this.isAutoExplore ? true : false;
      }
      
      private function onExploreAllHandler(param1:MouseEvent) : void
      {
         this.dispatchEvent(new GemExploreEvent(GemExploreEvent.EXPLORE_ALL,this.onceSaleId,this.onceSalePos));
      }
      
      private function stopAutoExplore(param1:MouseEvent) : void
      {
      }
      
      private function exploreHandler(param1:MouseEvent) : void
      {
         var _loc6_:ExploreScene = null;
         var _loc2_:Icon = param1.target as Icon;
         var _loc3_:Point = _loc2_.localToGlobal(new Point(0,0));
         var _loc4_:int = int(this.scenesArr.length);
         var _loc5_:int = 0;
         while(_loc5_ < _loc4_)
         {
            _loc6_ = this.scenesArr[_loc5_];
            if(_loc6_.sceneImg == _loc2_)
            {
               this.dispatchEvent(new GemExploreEvent(GemExploreEvent.EXPLORE,[_loc3_],[_loc6_.id]));
               break;
            }
            _loc5_++;
         }
      }
      
      private function goldExploreHandler(param1:MouseEvent) : void
      {
         this.dispatchEvent(new GemExploreEvent(GemExploreEvent.GOLD_EXPLORE,[],[]));
      }
      
      private function onSlotClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:int = int(param1.target.parent.parent.itemId);
         var _loc3_:int = int(param1.target.parent.parent.id);
         this.dispatchEvent(new GemExploreEvent(GemExploreEvent.GET_ONE,[_loc2_],[_loc3_]));
      }
      
      private function onSaleTextHandler(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         if(!PackPassWordLockDataManager.getInstance().popUpLockWindow())
         {
            _loc2_ = int(param1.target.parent.itemId);
            _loc3_ = int(param1.target.parent.id);
            this.dispatchEvent(new GemExploreEvent(GemExploreEvent.SALE,[_loc2_],[_loc3_]));
         }
      }
      
      private function onGetAllHandler(param1:MouseEvent) : void
      {
         this.dispatchEvent(new GemExploreEvent(GemExploreEvent.GET_ALL,[],[]));
      }
      
      private function onSaleAllHandler(param1:MouseEvent) : void
      {
         this.dispatchEvent(new GemExploreEvent(GemExploreEvent.SALE_ALL,this.onceSaleId,this.onceSalePos));
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(GemExploreMediator.NAME);
      }
   }
}

