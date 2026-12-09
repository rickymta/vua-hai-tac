package spirit.mvc.mediator
{
   import flash.display.MovieClip;
   import flash.events.DataEvent;
   import flash.events.MouseEvent;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.spirit.SpiritData;
   import game.data.spirit.SpiritGetAwardWinAlt;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.Core;
   import mmo.ui.control.PopUpCenter;
   import org.puremvc.as3.interfaces.INotification;
   import spirit.mvc.SpiritUtil;
   import spirit.mvc.command.SpiritSceneCommand;
   import spirit.mvc.event.SpiritEvent;
   import spirit.mvc.proxy.SpiritDataProxy;
   import spirit.mvc.view.SpiritSceneSprite;
   import util.openModule;
   
   public class SpiritSceneMediator extends PirateMediator
   {
      
      public static const NAME:String = "spirit.mvc.mediator.SpiritSceneMediator";
      
      private var selectSpiritUid:String = "";
      
      private var view:SpiritSceneSprite;
      
      private var _isInit:Boolean;
      
      private var _showDt:String = "";
      
      public function SpiritSceneMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.view = param1 as SpiritSceneSprite;
         this.view.showHandler = this.showHandler;
         this.view.closeHandler = this.closeHandler;
         this.view.btn_spiritHeritage.addEventListener(MouseEvent.CLICK,this.openSpiritHeritage_Handler);
         this.view.btn_spiritCave.addEventListener(MouseEvent.CLICK,this.openSpiritCave_Handler);
         this.view.btn_guideBook.addEventListener(MouseEvent.CLICK,this.openGudeBook_Handler);
         this.view.btn_partner.addEventListener(MouseEvent.CLICK,this.openPartner_Handler);
         this.view.btn_bag.addEventListener(MouseEvent.CLICK,this.openBag_Handler);
         this.view.btn_back.addEventListener(MouseEvent.CLICK,this.back_Handler);
         this.view.bottomPane.addEventListener(SpiritEvent.SPIRIT_OPEN_FORESTSLOT,this.openForestSlot_Handler);
         this.view.bottomPane.addEventListener(DataEvent.DATA,this.bottomSelectSpiritHandler);
         this.view.spiritMoveScience.addEventListener(DataEvent.DATA,this.forestSelectSpiritHandler);
         this.view.treasureBox.addEventListener(MouseEvent.ROLL_OVER,this.treasureBoxOver);
         this.view.treasureBox.addEventListener(MouseEvent.ROLL_OUT,this.treasureBoxOut);
         this.view.treasureBox.addEventListener(MouseEvent.CLICK,this.treasureBoxClick);
         this.view.treasureBox["state"] = 1;
         this.outMc(this.view.treasureBox);
      }
      
      private function treasureBoxOver(param1:MouseEvent) : void
      {
         this.overMc(param1.currentTarget as MovieClip);
      }
      
      private function treasureBoxOut(param1:MouseEvent) : void
      {
         this.outMc(param1.currentTarget as MovieClip);
      }
      
      private function treasureBoxClick(param1:MouseEvent) : void
      {
         this.openTreasureWin();
      }
      
      private function openTreasureWin() : void
      {
         var _loc1_:SpiritDataProxy = facade.retrieveProxy(SpiritDataProxy.NAME) as SpiritDataProxy;
         var _loc2_:Array = _loc1_.getRewardItemList();
         var _loc3_:SpiritGetAwardWinAlt = new SpiritGetAwardWinAlt(_loc2_);
         PopUpCenter.addPopUp(SpiritGetAwardWinAlt.NAME,_loc3_,true,true);
      }
      
      private function overMc(param1:MovieClip) : void
      {
         var _loc2_:int = int(param1["state"]);
         switch(_loc2_)
         {
            case 1:
               param1.gotoAndStop(2);
               break;
            case 2:
               param1.gotoAndStop(2);
               break;
            case 3:
               param1.gotoAndPlay(3);
         }
      }
      
      private function outMc(param1:MovieClip) : void
      {
         var _loc2_:int = int(param1["state"]);
         switch(_loc2_)
         {
            case 1:
               param1.gotoAndStop(1);
               break;
            case 2:
               param1.gotoAndStop(2);
               break;
            case 3:
               param1.gotoAndPlay(3);
         }
      }
      
      private function openSpiritHeritage_Handler(param1:MouseEvent = null) : void
      {
         param1 && param1.stopImmediatePropagation();
         openModule(ModuleName.SPIRIT_HERITAGE_WINDOW,true,null,false,true);
      }
      
      private function openSpiritCave_Handler(param1:MouseEvent = null) : void
      {
         param1 && param1.stopImmediatePropagation();
         openModule(ModuleName.SPIRIT_ROOM_MODULE,true,null,true,true);
      }
      
      private function openGudeBook_Handler(param1:MouseEvent = null) : void
      {
         param1 && param1.stopImmediatePropagation();
         openModule(ModuleName.SPIRIT_BOOK_MODULE,true,null,true,true);
      }
      
      private function openPartner_Handler(param1:MouseEvent = null) : void
      {
         param1 && param1.stopImmediatePropagation();
         openModule(ModuleName.module_role_heroesPannel);
      }
      
      private function openBag_Handler(param1:MouseEvent = null) : void
      {
         param1 && param1.stopImmediatePropagation();
         openModule(ModuleName.module_backPack);
      }
      
      private function back_Handler(param1:MouseEvent = null) : void
      {
         param1 && param1.stopImmediatePropagation();
         this.selectSpiritUid = "";
         AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_SpiritInfoWin,ModuleParams.act_Close));
         GameScene.closeScene(GameScene.SPIRIT_FOREST);
      }
      
      private function openForestSlot_Handler(param1:SpiritEvent) : void
      {
         sendNotification(NoticeConst.CS_SPIRIT_SCENE_OPENFORESTSLOT);
      }
      
      private function bottomSelectSpiritHandler(param1:DataEvent) : void
      {
         this.selectSpiritUid = String(param1.data);
         openModule(ModuleName.module_SpiritInfoWin,false,this.selectSpiritUid,false);
         this.view.spiritMoveScience.setSelectSpirit(this.selectSpiritUid);
      }
      
      private function forestSelectSpiritHandler(param1:DataEvent) : void
      {
         var _loc2_:String = String(param1.data);
         this.openSpiritInfoWin(_loc2_);
      }
      
      private function openSpiritInfoWin(param1:String) : void
      {
         this.selectSpiritUid = param1;
         openModule(ModuleName.module_SpiritInfoWin,false,this.selectSpiritUid,false);
         this.view.bottomPane.selectSpiritBySpiritUid(this.selectSpiritUid);
      }
      
      private function closeHandler() : void
      {
         this._isInit = false;
      }
      
      private function showHandler(param1:Object = null) : void
      {
         if(param1)
         {
            this._showDt = param1.show;
         }
         if(!this._isInit)
         {
            sendNotification(NoticeConst.CS_SPIRIT_GETGROUPINFO);
            return;
         }
         checkDataAvialable(this.checkOver);
      }
      
      private function checkOver() : void
      {
         var _loc1_:SpiritDataProxy = null;
         var _loc2_:Array = null;
         this.updateTreasureBox();
         this.updateForestSpirit();
         this.updateLeftState();
         this.updateBottomList();
         switch(this._showDt)
         {
            case SpiritUtil.SHOW_SPIRIT_HERITAGE:
               this.openSpiritHeritage_Handler();
               break;
            case SpiritUtil.SHOW_SPIRIT_TRAINING:
               _loc1_ = facade.retrieveProxy(SpiritDataProxy.NAME) as SpiritDataProxy;
               _loc2_ = _loc1_.getForestSpiritList();
               if(_loc2_.length)
               {
                  this.openSpiritInfoWin(_loc2_[0].uid);
               }
         }
      }
      
      private function updateTreasureBox() : void
      {
         var _loc1_:SpiritDataProxy = facade.retrieveProxy(SpiritDataProxy.NAME) as SpiritDataProxy;
         var _loc2_:Boolean = _loc1_.getForestCanReward();
         if(!_loc2_)
         {
            this.view.treasureBox["state"] = 1;
         }
         else
         {
            this.view.treasureBox["state"] = 3;
         }
         this.outMc(this.view.treasureBox);
      }
      
      private function updateForestSpirit() : void
      {
         var _loc1_:SpiritDataProxy = facade.retrieveProxy(SpiritDataProxy.NAME) as SpiritDataProxy;
         this.view.updateForest(_loc1_.getForestSpiritDic(),_loc1_.getEquipSpiritUid());
      }
      
      private function updateSpiritInfo(param1:String) : void
      {
         var _loc2_:SpiritDataProxy = facade.retrieveProxy(SpiritDataProxy.NAME) as SpiritDataProxy;
         var _loc3_:SpiritData = _loc2_.getSpiritDataByUid(param1);
         this.view.updateSpiritInfo(_loc3_,_loc2_.getEquipSpiritUid());
      }
      
      private function addForestSpirit(param1:String) : void
      {
         var _loc2_:SpiritDataProxy = facade.retrieveProxy(SpiritDataProxy.NAME) as SpiritDataProxy;
         var _loc3_:SpiritData = _loc2_.getSpiritDataByUid(param1);
         this.view.addSpirit(_loc3_,_loc2_.getEquipSpiritUid());
      }
      
      private function delForestSpirit(param1:String) : void
      {
         this.view.delSpirit(param1);
      }
      
      private function updateLeftState() : void
      {
         var _loc1_:SpiritDataProxy = facade.retrieveProxy(SpiritDataProxy.NAME) as SpiritDataProxy;
         this.view.leftState.setData(_loc1_.getHuntSpiritList(),_loc1_.getForestSpiritList());
      }
      
      private function updateBottomList(param1:Boolean = true) : void
      {
         var _loc2_:SpiritDataProxy = facade.retrieveProxy(SpiritDataProxy.NAME) as SpiritDataProxy;
         this.view.bottomPane.setData(_loc2_.getForestSpiritList(),_loc2_.getSpiritForestCurSlots(),_loc2_.getSpiritForestMaxSlots(),param1);
      }
      
      private function changePetExpHandler(param1:DataEvent) : void
      {
      }
      
      override public function onRegister() : void
      {
         AppFacade.instance.registerMultiCommand(SpiritSceneCommand,NoticeConst.CS_SPIRIT_SCENE_OPENFORESTSLOT,NoticeConst.CS_SPIRIT_SCENE_GETHUNTREWARD,NoticeConst.CS_SPIRIT_GETGROUPINFO);
      }
      
      override public function onRemove() : void
      {
         AppFacade.instance.removeMultiCommand(NoticeConst.CS_SPIRIT_SCENE_OPENFORESTSLOT,NoticeConst.CS_SPIRIT_SCENE_GETHUNTREWARD,NoticeConst.CS_SPIRIT_GETGROUPINFO);
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().spiritGroupData];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = null;
         var _loc3_:String = null;
         var _loc4_:String = null;
         var _loc5_:SpiritDataProxy = null;
         var _loc6_:SpiritData = null;
         _loc2_ = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.SC_SPIRIT_INFO_NORMALADDEXP:
            case NoticeConst.SC_SPIRIT_INFO_GOLDADDEXP:
            case NoticeConst.SC_SPIRIT_INFO_ITEMADDEXP:
               this.updateSpiritInfo(_loc2_ as String);
               break;
            case NoticeConst.SC_SPIRIT_SCENE_OPENFORESTSLOT:
               this.updateBottomList(false);
               break;
            case NoticeConst.SC_SPIRITE_TOINFOREST:
               _loc3_ = _loc2_.uid;
               this.addForestSpirit(_loc3_);
               this.updateLeftState();
               this.updateBottomList(false);
               break;
            case NoticeConst.SC_SPIRIT_SCENE_PUTINTOCAVE:
               _loc4_ = _loc2_ as String;
               _loc5_ = facade.retrieveProxy(SpiritDataProxy.NAME) as SpiritDataProxy;
               _loc6_ = _loc5_.getSpiritDataByUid(_loc4_);
               if(_loc6_.cave_status)
               {
                  this.delForestSpirit(_loc4_);
               }
               this.updateLeftState();
               this.updateBottomList(false);
               AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_SpiritInfoWin,ModuleParams.act_Close));
               break;
            case NoticeConst.SC_SPIRIT_SCENE_GETHUNTREWARD:
            case NoticeConst.SC_SPIRIT_GETGROUPINFO:
               this._isInit = true;
               this.showHandler();
               break;
            case NoticeConst.SC_SPIRIT_EQUIP:
               sendNotification(NoticeConst.CS_SPIRIT_GETGROUPINFO);
               break;
            case NoticeConst.SC_USE_SPIRITITEM_SUCCESS:
               this.showHandler();
               break;
            case NoticeConst.SPIRIT_START_HUNT:
               this.updateLeftState();
               break;
            case NoticeConst.SPIRIT_HUNT_REWARD:
               this.updateTreasureBox();
               break;
            case NoticeConst.SC_SPIRIT_HERITAGE_EXP:
               this.updateForestSpirit();
               break;
            case NoticeConst.STAGE_RESIZE:
               this.view.bottomPane.x = (Core.stgW - this.view.bottomPane.width) / 2;
               this.view.bottomPane.y = Core.stgH - this.view.bottomPane.PANE_DEF_HEIGHT;
               this.view.topMenu.x = Core.stgW - 284;
               this.view.topMenu.y = 0;
               if(Core.stgW >= 1260)
               {
                  this.view.canMoveSp.x = 0;
               }
               if(Core.stgH >= 660)
               {
                  this.view.canMoveSp.y = 0;
               }
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.STAGE_RESIZE,NoticeConst.SC_SPIRIT_INFO_NORMALADDEXP,NoticeConst.SC_SPIRIT_INFO_GOLDADDEXP,NoticeConst.SC_SPIRIT_INFO_ITEMADDEXP,NoticeConst.SC_SPIRIT_SCENE_OPENFORESTSLOT,NoticeConst.SC_SPIRITE_TOINFOREST,NoticeConst.SC_SPIRIT_SCENE_PUTINTOCAVE,NoticeConst.SC_SPIRIT_SCENE_GETHUNTREWARD,NoticeConst.SC_SPIRIT_GETGROUPINFO,NoticeConst.SC_USE_SPIRITITEM_SUCCESS,NoticeConst.SC_SPIRIT_EQUIP,NoticeConst.SPIRIT_START_HUNT,NoticeConst.SPIRIT_HUNT_REWARD,NoticeConst.SC_SPIRIT_HERITAGE_EXP];
      }
   }
}

