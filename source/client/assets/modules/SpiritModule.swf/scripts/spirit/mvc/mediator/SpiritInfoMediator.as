package spirit.mvc.mediator
{
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.spirit.SpiritData;
   import game.data.spirit.SpiritModuleRewardLookWin;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.ui.control.PopUpCenter;
   import org.puremvc.as3.interfaces.INotification;
   import spirit.mvc.command.SpiritInfoCommand;
   import spirit.mvc.event.SpiritEvent;
   import spirit.mvc.proxy.SpiritDataProxy;
   import spirit.mvc.view.SpiritInfoWin;
   import util.openModule;
   
   public class SpiritInfoMediator extends PirateMediator
   {
      
      public static const NAME:String = "spirit.mvc.mediator.SpiritInfoMediator";
      
      private var selectSpiritId:String = "";
      
      private var selectSpiritData:SpiritData;
      
      private var selectItemData:String = "";
      
      private var view:SpiritInfoWin;
      
      public function SpiritInfoMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.view = param1 as SpiritInfoWin;
         this.view.showHandler = this.showHandler;
         this.view.closeHandler = this.closeHandler;
         this.view.btn_close.addEventListener(MouseEvent.CLICK,this.onCloseBtnClick);
         this.view.imagePane.btn_take.addEventListener(MouseEvent.CLICK,this.onTakeBtnClick);
         this.view.trainingPane.btn_expTrain.addEventListener(MouseEvent.CLICK,this.onExpTrainBtnClick);
         this.view.trainingPane.btn_expTrain_oneKey.addEventListener(MouseEvent.CLICK,this.onExpTrainOneKeyBtnClick);
         this.view.trainingPane.btn_goldTrain.addEventListener(MouseEvent.CLICK,this.onGoldTrainBtnClick);
         this.view.trainingPane.btn_goldTrain_oneKey.addEventListener(MouseEvent.CLICK,this.onGoldTrainOneKeyBtnClick);
         this.view.trainingPane.radio_powder1.addEventListener(MouseEvent.CLICK,this.onRadioPowderClick);
         this.view.trainingPane.radio_powder2.addEventListener(MouseEvent.CLICK,this.onRadioPowderClick);
         this.view.trainingPane.radio_powder3.addEventListener(MouseEvent.CLICK,this.onRadioPowderClick);
         this.view.trainingPane.btn_powderTrain.addEventListener(MouseEvent.CLICK,this.onPowerTrainBtnClick);
         this.view.trainingPane.btn_powderTrain_oneKey.addEventListener(MouseEvent.CLICK,this.onPowerTrainOneKeyBtnClick);
         this.view.trainingPane.btn_putCave.addEventListener(MouseEvent.CLICK,this.onPutCaveBtnClick);
         this.view.trainingPane.btn_huntPreview.addEventListener(MouseEvent.CLICK,this.onHuntPreviewBtnClick);
         this.view.trainingPane.addEventListener(SpiritEvent.SPIRIT_HUNT_START,this.onSpiritHuntStart);
      }
      
      private function onCloseBtnClick(param1:MouseEvent) : void
      {
         facade.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_SpiritInfoWin,ModuleParams.act_Close));
      }
      
      private function onTakeBtnClick(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         openModule(ModuleName.module_role_heroesPannel);
      }
      
      private function onExpTrainBtnClick(param1:MouseEvent) : void
      {
         sendNotification(NoticeConst.CS_SPIRIT_INFO_NORMALADDEXP,{
            "uid":this.selectSpiritId,
            "spiritData":this.selectSpiritData
         });
      }
      
      private function onExpTrainOneKeyBtnClick(param1:MouseEvent) : void
      {
         sendNotification(NoticeConst.CS_SPIRIT_INFO_NORMALADDEXP_ONEKEY,{
            "uid":this.selectSpiritId,
            "spiritData":this.selectSpiritData
         });
      }
      
      private function onGoldTrainBtnClick(param1:MouseEvent) : void
      {
         sendNotification(NoticeConst.CS_SPIRIT_INFO_GOLDADDEXP,{
            "uid":this.selectSpiritId,
            "spiritData":this.selectSpiritData
         });
      }
      
      private function onGoldTrainOneKeyBtnClick(param1:MouseEvent) : void
      {
         sendNotification(NoticeConst.CS_SPIRIT_INFO_GOLDADDEXP_ONEKEY,{
            "uid":this.selectSpiritId,
            "spiritData":this.selectSpiritData
         });
      }
      
      private function onRadioPowderClick(param1:MouseEvent) : void
      {
         this.selectItemData = param1.currentTarget.name;
      }
      
      private function onPowerTrainBtnClick(param1:MouseEvent) : void
      {
         sendNotification(NoticeConst.CS_SPIRIT_INFO_ITEMADDEXP,{
            "uid":this.selectSpiritId,
            "spiritData":this.selectSpiritData,
            "itemData":this.selectItemData
         });
      }
      
      private function onPowerTrainOneKeyBtnClick(param1:MouseEvent) : void
      {
         sendNotification(NoticeConst.CS_SPIRIT_INFO_ITEMADDEXP_ONEKEY,{
            "uid":this.selectSpiritId,
            "spiritData":this.selectSpiritData,
            "itemData":this.selectItemData
         });
      }
      
      private function onPutCaveBtnClick(param1:MouseEvent) : void
      {
         sendNotification(NoticeConst.CS_SPIRIT_SCENE_PUTINTOCAVE,{
            "uid":this.selectSpiritId,
            "spiritData":this.selectSpiritData
         });
      }
      
      private function onHuntPreviewBtnClick(param1:MouseEvent) : void
      {
         var _loc2_:SpiritModuleRewardLookWin = new SpiritModuleRewardLookWin(this.selectSpiritData.tid);
         PopUpCenter.addPopUp(SpiritModuleRewardLookWin.NAME,_loc2_,true,true);
      }
      
      private function onSpiritHuntStart(param1:SpiritEvent) : void
      {
         sendNotification(SpiritEvent.SPIRIT_HUNT_START,param1.param);
      }
      
      private function showHandler(param1:Object) : void
      {
         this.selectSpiritId = String(param1);
         checkDataAvialable(this.checkOver);
      }
      
      private function checkOver() : void
      {
         var _loc1_:SpiritDataProxy = facade.retrieveProxy(SpiritDataProxy.NAME) as SpiritDataProxy;
         var _loc2_:SpiritData = _loc1_.getSpiritDataByUid(this.selectSpiritId);
         this.selectSpiritData = _loc2_;
         if(!_loc2_)
         {
            return;
         }
         this.view.imagePane.setData(_loc2_);
         this.view.propertyPane.setData(_loc2_);
         this.updateTrainingPane();
      }
      
      private function updateTrainingPane() : void
      {
         var _loc1_:SpiritDataProxy = facade.retrieveProxy(SpiritDataProxy.NAME) as SpiritDataProxy;
         var _loc2_:SpiritData = _loc1_.getSpiritDataByUid(this.selectSpiritId);
         var _loc3_:int = _loc1_.getSpiritNormalFeedTimes();
         var _loc4_:int = _loc1_.getSpiritGoldFeedTimes();
         this.view.trainingPane.setData(_loc2_,_loc3_,_loc4_);
      }
      
      private function updateHuntCountdown() : void
      {
         var _loc1_:SpiritDataProxy = facade.retrieveProxy(SpiritDataProxy.NAME) as SpiritDataProxy;
         var _loc2_:SpiritData = _loc1_.getSpiritDataByUid(this.selectSpiritId);
         this.view.trainingPane.setHuntCountdown(_loc2_);
      }
      
      private function closeHandler() : void
      {
      }
      
      override public function onRegister() : void
      {
         AppFacade.instance.registerMultiCommand(SpiritInfoCommand,NoticeConst.CS_SPIRIT_INFO_NORMALADDEXP,NoticeConst.CS_SPIRIT_INFO_NORMALADDEXP_ONEKEY,NoticeConst.CS_SPIRIT_INFO_GOLDADDEXP,NoticeConst.CS_SPIRIT_INFO_GOLDADDEXP_ONEKEY,NoticeConst.CS_SPIRIT_INFO_ITEMADDEXP,NoticeConst.CS_SPIRIT_INFO_ITEMADDEXP_ONEKEY,NoticeConst.CS_SPIRIT_SCENE_PUTINTOCAVE);
      }
      
      override public function onRemove() : void
      {
         AppFacade.instance.removeMultiCommand(NoticeConst.CS_SPIRIT_INFO_NORMALADDEXP,NoticeConst.CS_SPIRIT_INFO_NORMALADDEXP_ONEKEY,NoticeConst.CS_SPIRIT_INFO_GOLDADDEXP,NoticeConst.CS_SPIRIT_INFO_GOLDADDEXP_ONEKEY,NoticeConst.CS_SPIRIT_INFO_ITEMADDEXP,NoticeConst.CS_SPIRIT_INFO_ITEMADDEXP_ONEKEY,NoticeConst.CS_SPIRIT_SCENE_PUTINTOCAVE);
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().spiritGroupData];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.SC_SPIRIT_EQUIP:
            case NoticeConst.SC_SPIRIT_UNEQUIP:
               this.checkOver();
               break;
            case NoticeConst.SC_SPIRIT_INFO_NORMALADDEXP:
            case NoticeConst.SC_SPIRIT_INFO_GOLDADDEXP:
            case NoticeConst.SC_SPIRIT_INFO_ITEMADDEXP:
               this.checkOver();
               break;
            case NoticeConst.SC_SPIRIT_SCENE_PUTINTOCAVE:
               break;
            case NoticeConst.SC_SPIRIT_SCENE_GETHUNTREWARD:
            case NoticeConst.SC_SPIRIT_GETGROUPINFO:
               this.checkOver();
               break;
            case NoticeConst.SPIRIT_START_HUNT:
            case NoticeConst.SPIRIT_START_HUNT_TIMER:
               if(this.selectSpiritId == _loc2_ as String)
               {
                  this.updateHuntCountdown();
               }
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_SPIRIT_EQUIP,NoticeConst.SC_SPIRIT_UNEQUIP,NoticeConst.SC_SPIRIT_INFO_NORMALADDEXP,NoticeConst.SC_SPIRIT_INFO_GOLDADDEXP,NoticeConst.SC_SPIRIT_INFO_ITEMADDEXP,NoticeConst.SC_SPIRIT_SCENE_PUTINTOCAVE,NoticeConst.SC_SPIRIT_SCENE_GETHUNTREWARD,NoticeConst.SC_SPIRIT_GETGROUPINFO,NoticeConst.SPIRIT_START_HUNT,NoticeConst.SPIRIT_START_HUNT_TIMER];
      }
   }
}

