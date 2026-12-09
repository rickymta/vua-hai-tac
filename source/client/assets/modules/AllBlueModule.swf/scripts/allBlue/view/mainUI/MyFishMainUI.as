package allBlue.view.mainUI
{
   import allBlue.dataManager.AllBlueManager;
   import allBlue.dataVo.OrderData;
   import allBlue.mediator.MyFishMediator;
   import allBlue.util.AllBlueUtil;
   import allBlue.view.component.FishMove;
   import allBlue.view.fish.AppreciateFishWin;
   import allBlue.view.fish.CatchFishInfoUI;
   import allBlue.view.fish.CatchFishUI;
   import allBlue.view.fish.FishIntroWin;
   import allBlue.view.fish.FishOrderUI;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import game.core.scene.GameScene;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.modules.allblue.AllBlueBreedFishProxy;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.ImgButton;
   import util.Globalization;
   
   public class MyFishMainUI extends UISprite
   {
      
      private var _topContainer:Sprite;
      
      private var _equipmentUpBtn:ImgButton;
      
      private var _bagBtn:ImgButton;
      
      private var _partnerBtn:ImgButton;
      
      public var exitBtn:ImgButton;
      
      public var fishOrderUI:FishOrderUI;
      
      private var _catchContainer:Sprite;
      
      public var catchFishUI:CatchFishUI;
      
      public var catchInfoUI:CatchFishInfoUI;
      
      private var _catchFishMc:MovieClip;
      
      private var _helpBtn:ImgButton;
      
      private var _appBtn:ImgButton;
      
      private var _appFishWin:AppreciateFishWin;
      
      private var _bigFishContainer:Sprite;
      
      private var _fishBg:MovieClip;
      
      public function MyFishMainUI()
      {
         super();
         this._bigFishContainer = new Sprite();
         this._bigFishContainer.y = 100;
         this._bigFishContainer.mouseChildren = false;
         this._bigFishContainer.mouseEnabled = false;
         this.fishOrderUI = new FishOrderUI();
         this.addChild(this.fishOrderUI);
         this.fishOrderUI.y = 90;
         this._appBtn = new ImgButton(UIManager.getMultiUISkin("fishAppBtn"));
         this._appBtn.y = 350;
         this.addChild(this._appBtn);
         this._appBtn.addEventListener(MouseEvent.CLICK,this.onClickAppBtn);
         this._helpBtn = new ImgButton(UIManager.getMultiUISkin("catchFishHelp"));
         this._helpBtn.x = 70;
         this._helpBtn.y = 350;
         this.addChild(this._helpBtn);
         this._helpBtn.addEventListener(MouseEvent.CLICK,this.onClickHelpBtn);
         this._catchContainer = new Sprite();
         this._catchContainer.x = Core.stgW - 542 >> 1;
         this._catchContainer.y = Core.stgH - 554;
         this.addChild(this._catchContainer);
         this.catchFishUI = new CatchFishUI();
         this.catchFishUI.x = 50;
         this.catchFishUI.tankCloseBtn.addEventListener(MouseEvent.CLICK,this.onClickClose);
         this.catchInfoUI = new CatchFishInfoUI();
         this.catchInfoUI.y = 400;
         this._catchFishMc = AssetManager.getMc("CatchFishNet");
         this._catchFishMc.stop();
         this._catchFishMc.x = Core.stgW - this._catchFishMc.width >> 1;
         this._catchFishMc.y = Core.stgH - this._catchFishMc.height >> 1;
         this._catchFishMc.x += 100;
         this._catchFishMc.y += 50;
         this._appFishWin = new AppreciateFishWin();
         AppFacade.instance.registerMediator(new MyFishMediator(this));
         this.mouseEnabled = false;
      }
      
      private function onClickHelpBtn(param1:MouseEvent) : void
      {
         var _loc2_:FishIntroWin = new FishIntroWin();
         PopUpCenter.addPopUp(FishIntroWin.NAME,_loc2_,true,true);
      }
      
      private function onClickAppBtn(param1:MouseEvent) : void
      {
         PopUpCenter.addPopUp(AppreciateFishWin.NAME,this._appFishWin,true,true);
      }
      
      private function onExit(param1:MouseEvent) : void
      {
         var _loc2_:AllBlueBreedFishProxy = null;
         if(!AppFacade.instance.hasProxy(AllBlueBreedFishProxy.NAME))
         {
            AppFacade.instance.registerProxy(new AllBlueBreedFishProxy());
         }
         _loc2_ = AppFacade.instance.retrieveProxy(AllBlueBreedFishProxy.NAME) as AllBlueBreedFishProxy;
         _loc2_ && _loc2_.getMyFishInfo();
         GameScene.closeScene(GameScene.ALLBLUE);
      }
      
      private function onClickBtnHandler(param1:MouseEvent) : void
      {
         var _loc2_:ModuleParams = null;
         switch(param1.target)
         {
            case this._partnerBtn:
               _loc2_ = new ModuleParams(ModuleName.module_role_heroesPannel,ModuleParams.act_Open);
               break;
            case this._bagBtn:
               _loc2_ = new ModuleParams(ModuleName.module_backPack,ModuleParams.act_Open);
         }
         if(_loc2_ == null)
         {
            return;
         }
         _loc2_.isCenter = true;
         _loc2_.isModel = true;
         if(_loc2_)
         {
            if(PopUpCenter.containsWin(_loc2_.moduleName))
            {
               _loc2_.action = ModuleParams.act_Close;
            }
            AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
         }
      }
      
      private function onClickClose(param1:MouseEvent) : void
      {
         this.closeFishCatch();
      }
      
      public function removeBigFish() : void
      {
         var _loc1_:FishMove = null;
         this._bigFishContainer.parent && this._bigFishContainer.parent.removeChild(this._bigFishContainer);
         while(this._bigFishContainer.numChildren)
         {
            _loc1_ = this._bigFishContainer.removeChildAt(0) as FishMove;
            _loc1_.remove();
            _loc1_ = null;
         }
      }
      
      public function addFishUI(param1:Boolean) : void
      {
         this._fishBg = AssetManager.getMc("AllBlueFishBg");
         this.addChildAt(this._fishBg,0);
         this._topContainer = new Sprite();
         this.addChild(this._topContainer);
         this._equipmentUpBtn = new ImgButton(UIManager.getMultiUISkin("equipmentSmithBtn"));
         this._topContainer.addChild(this._equipmentUpBtn);
         this._equipmentUpBtn.addEventListener(MouseEvent.CLICK,this.onClickBtnHandler);
         if(!param1)
         {
            this._equipmentUpBtn.setToolTip(Globalization.getString("allBlueFish.67"));
            this._equipmentUpBtn.filters = [FilterLib.enbaleFilter];
            AllBlueUtil.setBtnBehavier(false,this._equipmentUpBtn);
         }
         this._partnerBtn = new ImgButton(UIManager.getMultiUISkin("partner2"));
         this._partnerBtn.x = this._equipmentUpBtn.x + this._equipmentUpBtn.width + 8;
         this._partnerBtn.y = 8;
         this._topContainer.addChild(this._partnerBtn);
         this._partnerBtn.addEventListener(MouseEvent.CLICK,this.onClickBtnHandler);
         this._bagBtn = new ImgButton(UIManager.getMultiUISkin("bag"));
         this._bagBtn.x = this._partnerBtn.x + this._partnerBtn.width + 8;
         this._topContainer.addChild(this._bagBtn);
         this._bagBtn.addEventListener(MouseEvent.CLICK,this.onClickBtnHandler);
         this.exitBtn = new ImgButton(UIManager.getMultiUISkin("btn_return"));
         this.exitBtn.x = this._bagBtn.x + this._bagBtn.width + 8;
         this.exitBtn.y = 4;
         this._topContainer.addChild(this.exitBtn);
         this.exitBtn.addEventListener(MouseEvent.CLICK,this.onExit);
         this._topContainer.x = Core.stgW - this._topContainer.width;
         this._topContainer.y = 2;
      }
      
      public function showCatchWin(param1:Array, param2:int, param3:int, param4:int) : void
      {
         this._catchContainer.addChild(this.catchFishUI);
         if(param1 == null)
         {
            return;
         }
         if(param1.length == 0 && param2 == 0)
         {
            this.catchFishUI.showStartCatch();
            this.catchInfoUI.parent && this.catchInfoUI.parent.removeChild(this.catchInfoUI);
         }
         else
         {
            this.catchFishUI.fishEnter(param1);
            this._catchContainer.addChild(this.catchInfoUI);
            this.catchInfoUI.updateCatchFishData(param4,param3,param2);
         }
      }
      
      public function closeFishCatch() : void
      {
         this.catchFishUI.parent && this.catchFishUI.parent.removeChild(this.catchFishUI);
         this.catchInfoUI.parent && this.catchInfoUI.parent.removeChild(this.catchInfoUI);
      }
      
      public function showFishInSea(param1:Array) : void
      {
         var _loc2_:OrderData = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:String = null;
         var _loc7_:MovieClip = null;
         var _loc8_:FishMove = null;
         var _loc9_:int = 0;
         var _loc10_:MovieClip = null;
         if(param1 == null)
         {
            return;
         }
         this.removeBigFish();
         this.addChildAt(this._bigFishContainer,0);
         if(this._fishBg)
         {
            this.addChildAt(this._fishBg,0);
         }
         for each(_loc2_ in param1)
         {
            _loc3_ = _loc2_.fishId;
            _loc4_ = AllBlueManager.instance.getFishNumById(_loc3_);
            if(_loc4_ != 0)
            {
               _loc5_ = 0;
               if(_loc4_ >= 5)
               {
                  _loc9_ = _loc2_.multiple;
                  while(_loc5_ < _loc9_)
                  {
                     _loc10_ = AssetManager.getMc("GroupFish" + _loc3_);
                     _loc8_ = new FishMove(_loc10_,300,100,700,300);
                     _loc8_.lastY = 100 + Math.random() * 100;
                     if(_loc2_.isFirstEnter)
                     {
                        _loc8_.lastX = Core.stgW;
                     }
                     else
                     {
                        _loc8_.lastX = 300 + Math.random() * 800;
                     }
                     _loc8_.add();
                     _loc8_.move();
                     this._bigFishContainer.addChild(_loc8_);
                     _loc5_++;
                  }
               }
               else
               {
                  _loc9_ = _loc4_ * _loc2_.multiple;
                  while(_loc5_ < _loc9_)
                  {
                     _loc6_ = AllBlueManager.instance.getFishIconUrl(_loc3_,3);
                     _loc7_ = AssetManager.getMc(_loc6_);
                     _loc8_ = new FishMove(_loc7_,300,100,700,300);
                     _loc8_.lastY = 100 + Math.random() * 200;
                     if(_loc2_.isFirstEnter)
                     {
                        _loc8_.lastX = Core.stgW;
                     }
                     else
                     {
                        _loc8_.lastX = 300 + Math.random() * 800;
                     }
                     _loc8_.add();
                     _loc8_.move();
                     this._bigFishContainer.addChild(_loc8_);
                     _loc5_++;
                  }
               }
            }
         }
      }
      
      public function showCatchEffect() : void
      {
         this._catchFishMc.play();
         this.addChild(this._catchFishMc);
      }
      
      public function resize() : void
      {
         if(this._topContainer)
         {
            this._topContainer.x = Core.stgW - this._topContainer.width;
         }
         this.fishOrderUI.y = 90;
         this._catchContainer.x = Core.stgW - 542 >> 1;
         this._catchContainer.y = Core.stgH - 554;
      }
   }
}

