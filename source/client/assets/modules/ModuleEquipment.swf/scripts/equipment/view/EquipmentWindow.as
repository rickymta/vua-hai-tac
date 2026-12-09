package equipment.view
{
   import equipment.data.SmeltData;
   import equipment.data.SmeltManager;
   import equipment.event.EquipmentEvent;
   import equipment.mediator.EquipmentMediator;
   import equipment.view.ui.EquipmentMainUI;
   import flash.geom.Point;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.IModulePart;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.grainEffect.GrainMove;
   
   public class EquipmentWindow extends UISprite implements IModulePart
   {
      
      public static const POP_Y:int = 150;
      
      public var showHandler:Function;
      
      public var _equipmentMainUI:EquipmentMainUI;
      
      public var startPoint:Point;
      
      public var targetPoint:Point;
      
      public var ringGrain:GrainMove;
      
      public var magicGrain:GrainMove;
      
      public var ringGlobalPoint:Point;
      
      public var magicGlobalPoint:Point;
      
      public function EquipmentWindow()
      {
         super();
         this.isLive = false;
         this._equipmentMainUI = new EquipmentMainUI();
         this.addChild(this._equipmentMainUI);
         this.init();
         AppFacade.instance.registerMediator(new EquipmentMediator(this));
      }
      
      public function show(param1:Object) : void
      {
         this.showHandler(param1);
      }
      
      public function close() : void
      {
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.removeMediator(EquipmentMediator.NAME);
         this._equipmentMainUI.dispose();
         super.dispose();
      }
      
      private function init() : void
      {
         SmeltManager.smeltXML();
         SmeltManager.smeltTimes();
         SmeltManager.smeltBellyInfo();
         SmeltManager.getQualityGrade();
         SmeltManager.initArtisonData();
         this._equipmentMainUI.clickBtnHandlerFun = this.clickMainUIBtnHandler;
         this._equipmentMainUI.ringSmelt.startSmeltFun = this.ringSmeltHandler;
         this._equipmentMainUI.ringSmelt.startProductFun = this.ringProductHandler;
         this._equipmentMainUI.ringSmelt.startQuickFun = this.quickRingSmeltHandler;
         this._equipmentMainUI.ringSmelt.iconChangePlay = this.ringPlayComplete;
         this._equipmentMainUI.ringSmelt.qualitySlotMoveComplete = this.ringSlotMoveComplete;
         this.ringGrain = new GrainMove(1);
         this._equipmentMainUI.magicSmelt.startSmeltFun = this.magicSmeltHandler;
         this._equipmentMainUI.magicSmelt.startProductFun = this.magicProductHandler;
         this._equipmentMainUI.magicSmelt.startQuickFun = this.magicRingSmeltHandler;
         this._equipmentMainUI.magicSmelt.iconChangePlay = this.magicPlayComplete;
         this._equipmentMainUI.magicSmelt.qualitySlotMoveComplete = this.magicSlotMoveComplete;
         this.magicGrain = new GrainMove(1);
         this._equipmentMainUI.artisonLeaveFun = this.artisonLeave;
      }
      
      public function setEquipmentUIPoint() : void
      {
         this._equipmentMainUI.adaptionScreen();
      }
      
      public function setSmeltPanel(param1:SmeltData, param2:SmeltData, param3:SmeltData, param4:int, param5:Array, param6:int, param7:int) : void
      {
         this._equipmentMainUI.ringSmelt.setSmeltData(param1,1,param6,param4);
         this._equipmentMainUI.magicSmelt.setSmeltData(param2,2,param7,param4);
         this._equipmentMainUI.setCommonInfo(param3);
         this._equipmentMainUI.artisonUI.initArtisonNormal(param4);
         this._equipmentMainUI.artisonUI.setArtisanLevel(param5);
      }
      
      public function levelChangeUpdate(param1:int) : void
      {
         this._equipmentMainUI.ringSmelt.changeSmeltBelly(param1);
         this._equipmentMainUI.magicSmelt.changeSmeltBelly(param1);
         this._equipmentMainUI.artisonUI.updateHignArtisanLv(param1);
      }
      
      public function refreshSmeltPanel(param1:SmeltData, param2:int, param3:int, param4:int) : void
      {
         if(param2 == 1)
         {
            this._equipmentMainUI.ringSmelt.setSmeltData(param1,param2,param3,param4);
         }
         else if(param2 == 2)
         {
            this._equipmentMainUI.magicSmelt.setSmeltData(param1,param2,param3,param4);
         }
      }
      
      public function refreshQuickSmelt(param1:SmeltData, param2:int, param3:int, param4:int, param5:int) : void
      {
         if(param2 == 1)
         {
            this._equipmentMainUI.ringSmelt.setQuickSmeltData(param1,param2,param4,param5);
         }
         else if(param2 == 2)
         {
            this._equipmentMainUI.magicSmelt.setQuickSmeltData(param1,param2,param4,param5);
         }
      }
      
      public function lastNumRefresh(param1:SmeltData, param2:int, param3:int, param4:int) : void
      {
         if(param2 == 1)
         {
            this._equipmentMainUI.ringSmelt.refreshQuickPanel(param1,param2,param3,param4);
         }
         else if(param2 == 2)
         {
            this._equipmentMainUI.magicSmelt.refreshQuickPanel(param1,param2,param3,param4);
         }
      }
      
      public function refreshSmeltBtn(param1:int, param2:int) : void
      {
         if(param2 == 1)
         {
            this._equipmentMainUI.ringSmelt.setRadioView(param1);
         }
         else if(param2 == 2)
         {
            this._equipmentMainUI.magicSmelt.setRadioView(param1);
         }
      }
      
      public function forbidBtn(param1:int) : void
      {
         if(param1 == 1)
         {
            this._equipmentMainUI.ringSmelt.forbidSmeltBtn();
         }
         else if(param1 == 2)
         {
            this._equipmentMainUI.magicSmelt.forbidSmeltBtn();
         }
      }
      
      public function refreshCommonPanel(param1:SmeltData) : void
      {
         this._equipmentMainUI.setCommonInfo(param1);
      }
      
      public function updateArtisan(param1:Array, param2:int) : void
      {
         this._equipmentMainUI.artisonUI.setArtisanLevel(param1);
         this._equipmentMainUI.artisonUI.setArtisanSwfPos(param2);
      }
      
      private function ringSlotMoveComplete() : void
      {
         this.dispatchEvent(new EquipmentEvent(EquipmentEvent.SLOT_PLAY_COMPLETE,0,1));
      }
      
      private function magicSlotMoveComplete() : void
      {
         this.dispatchEvent(new EquipmentEvent(EquipmentEvent.SLOT_PLAY_COMPLETE,0,2));
      }
      
      private function quickRingSmeltHandler(param1:int, param2:Point, param3:Point) : void
      {
         this.startPoint = param2;
         this.targetPoint = param3;
         this.ringGlobalPoint = this._equipmentMainUI.ringSmelt.localToGlobal(new Point(0,EquipmentWindow.POP_Y));
         this.dispatchEvent(new EquipmentEvent(EquipmentEvent.QUICK_PRODUCT,param1,1));
      }
      
      private function magicRingSmeltHandler(param1:int, param2:Point, param3:Point) : void
      {
         this.startPoint = param2;
         this.targetPoint = param3;
         this.magicGlobalPoint = this._equipmentMainUI.magicSmelt.localToGlobal(new Point(0,EquipmentWindow.POP_Y));
         this.dispatchEvent(new EquipmentEvent(EquipmentEvent.QUICK_PRODUCT,param1,2));
      }
      
      private function ringSmeltHandler(param1:int, param2:Point, param3:Point) : void
      {
         this.startPoint = param2;
         this.targetPoint = param3;
         this.ringGlobalPoint = this._equipmentMainUI.ringSmelt.localToGlobal(new Point(0,EquipmentWindow.POP_Y));
         this.dispatchEvent(new EquipmentEvent(EquipmentEvent.SMELTING,param1,1));
      }
      
      private function ringProductHandler() : void
      {
         this.ringGlobalPoint = this._equipmentMainUI.ringSmelt.localToGlobal(new Point(0,EquipmentWindow.POP_Y));
         this.dispatchEvent(new EquipmentEvent(EquipmentEvent.PRODUCT,0,1));
      }
      
      private function magicSmeltHandler(param1:int, param2:Point, param3:Point) : void
      {
         this.startPoint = param2;
         this.targetPoint = param3;
         this.magicGlobalPoint = this._equipmentMainUI.magicSmelt.localToGlobal(new Point(0,EquipmentWindow.POP_Y));
         this.dispatchEvent(new EquipmentEvent(EquipmentEvent.SMELTING,param1,2));
      }
      
      private function magicProductHandler() : void
      {
         this.magicGlobalPoint = this._equipmentMainUI.magicSmelt.localToGlobal(new Point(0,EquipmentWindow.POP_Y));
         this.dispatchEvent(new EquipmentEvent(EquipmentEvent.PRODUCT,0,2));
      }
      
      public function getItemBack(param1:String, param2:int) : void
      {
         if(param2 == 1)
         {
            if(param1 == "play")
            {
               this._equipmentMainUI.ringSmelt.getItemPlay();
            }
            else if(param1 == "toBag")
            {
               this._equipmentMainUI.ringSmelt.iconMotionToBag();
            }
         }
         else if(param2 == 2)
         {
            if(param1 == "play")
            {
               this._equipmentMainUI.magicSmelt.getItemPlay();
            }
            else if(param1 == "toBag")
            {
               this._equipmentMainUI.magicSmelt.iconMotionToBag();
            }
         }
      }
      
      public function playGradSwf(param1:int, param2:int) : void
      {
         if(param2 == 1)
         {
            this._equipmentMainUI.ringSmelt.changeQuickSmeltSwf(param1,param2);
         }
         else if(param2 == 2)
         {
            this._equipmentMainUI.magicSmelt.changeQuickSmeltSwf(param1,param2);
         }
      }
      
      private function ringPlayComplete() : void
      {
         this.dispatchEvent(new EquipmentEvent(EquipmentEvent.PLAY_COMPLETE,0,1));
      }
      
      public function magicPlayComplete() : void
      {
         this.dispatchEvent(new EquipmentEvent(EquipmentEvent.PLAY_COMPLETE,0,2));
      }
      
      private function artisonLeave() : void
      {
         this.dispatchEvent(new EquipmentEvent(EquipmentEvent.ARTISON_EXPIRE,0,0));
      }
      
      private function clickMainUIBtnHandler(param1:*) : void
      {
         var _loc2_:ModuleParams = null;
         var _loc3_:EquipmentIntroWindow = null;
         switch(param1)
         {
            case this._equipmentMainUI.coolTimeBtn:
               this.dispatchEvent(new EquipmentEvent(EquipmentEvent.CLEAR_CDTIME,0,0));
               break;
            case this._equipmentMainUI.openArtisonBtn:
               this.dispatchEvent(new EquipmentEvent(EquipmentEvent.OPEN_ARTISON,0,0));
               break;
            case this._equipmentMainUI.bagBtn:
               this.dispatchEvent(new EquipmentEvent(EquipmentEvent.OPEN_BAG,0,0));
               break;
            case this._equipmentMainUI.exchangeBtn:
               _loc2_ = new ModuleParams(ModuleName.module_Equipment_Exchange,ModuleParams.act_Open);
               if(PopUpCenter.containsWin(ModuleName.module_Equipment_Exchange))
               {
                  _loc2_.action = ModuleParams.act_Close;
               }
               AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
               break;
            case this._equipmentMainUI.introBtn:
               if(PopUpCenter.containsWin(EquipmentIntroWindow.NAME))
               {
                  PopUpCenter.removePopUp(EquipmentIntroWindow.NAME);
               }
               else
               {
                  _loc3_ = new EquipmentIntroWindow();
                  PopUpCenter.addPopUp(EquipmentIntroWindow.NAME,_loc3_,true,true);
               }
         }
      }
   }
}

