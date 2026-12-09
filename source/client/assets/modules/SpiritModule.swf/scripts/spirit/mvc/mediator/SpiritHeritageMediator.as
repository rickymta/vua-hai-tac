package spirit.mvc.mediator
{
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.spirit.SpiritData;
   import game.data.spirit.SpiritManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ui.control.PopUpCenter;
   import org.puremvc.as3.interfaces.INotification;
   import spirit.mvc.command.SpiritHeritageCommand;
   import spirit.mvc.event.SpiritEvent;
   import spirit.mvc.proxy.SpiritDataProxy;
   import spirit.mvc.view.SpiritHeritageWin;
   import spirit.mvc.view.heritage.HeritageDescWin;
   import util.Globalization;
   
   public class SpiritHeritageMediator extends PirateMediator
   {
      
      public static const NAME:String = "spirit.mvc.mediator.SpiritHeritageMediator";
      
      private var view:SpiritHeritageWin;
      
      private var _selectCostDt:String = "";
      
      private var _selectSrcUid:String = "";
      
      private var _selectDesUid:String = "";
      
      public function SpiritHeritageMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.view = param1 as SpiritHeritageWin;
         this.view.showHander = this.showHandler;
         this.view.closeHander = this.closeHandler;
         this.view.leftList.addEventListener(SpiritEvent.SPIRIT_HERITAGE_LIST_SELECT,this.onLeftListSelect);
         this.view.rightList.addEventListener(SpiritEvent.SPIRIT_HERITAGE_LIST_SELECT,this.onRightListSelect);
         this.view.midPane.btn_desc.addEventListener(MouseEvent.CLICK,this.onDescBtnClick);
         this.view.midPane.btn_heritage.addEventListener(MouseEvent.CLICK,this.onHeritageBtnClick);
         this.view.midPane.radio_item.addEventListener(MouseEvent.CLICK,this.onRadioBtnClick);
         this.view.midPane.radio_gold.addEventListener(MouseEvent.CLICK,this.onRadioBtnClick);
      }
      
      private function onLeftListSelect(param1:SpiritEvent) : void
      {
         this._selectSrcUid = param1.param as String;
         var _loc2_:SpiritDataProxy = facade.retrieveProxy(SpiritDataProxy.NAME) as SpiritDataProxy;
         var _loc3_:SpiritData = _loc2_.getSpiritDataByUid(this._selectSrcUid);
         this.view.midPane.setLeftSpirit(_loc3_);
         this.maxExpCheck();
      }
      
      private function onRightListSelect(param1:SpiritEvent) : void
      {
         this._selectDesUid = param1.param as String;
         var _loc2_:SpiritDataProxy = facade.retrieveProxy(SpiritDataProxy.NAME) as SpiritDataProxy;
         var _loc3_:SpiritData = _loc2_.getSpiritDataByUid(this._selectDesUid);
         this.view.midPane.setRightSpirit(_loc3_);
         this.maxExpCheck();
      }
      
      private function maxExpCheck() : void
      {
         this.view.midPane.setOverExpTxt(0);
         if(!this._selectSrcUid.length || !this._selectDesUid.length)
         {
            return;
         }
         var _loc1_:SpiritDataProxy = facade.retrieveProxy(SpiritDataProxy.NAME) as SpiritDataProxy;
         var _loc2_:SpiritData = _loc1_.getSpiritDataByUid(this._selectSrcUid);
         var _loc3_:SpiritData = _loc1_.getSpiritDataByUid(this._selectDesUid);
         if(!_loc1_.isHeritageSpiritValid(_loc2_,_loc3_,false))
         {
            return;
         }
         var _loc4_:int = SpiritManager.instance.getTotalExpBylevel(_loc2_.tid,_loc2_.level) + _loc2_.exp;
         var _loc5_:int = int(SpiritManager.instance.getSpiritOverExp(_loc3_,_loc4_));
         this.view.midPane.setOverExpTxt(_loc5_);
      }
      
      private function onDescBtnClick(param1:MouseEvent) : void
      {
         var _loc2_:HeritageDescWin = new HeritageDescWin();
         PopUpCenter.addPopUp(HeritageDescWin.NAME,_loc2_,true,true);
      }
      
      private function onHeritageBtnClick(param1:MouseEvent) : void
      {
         var _loc2_:Object = {
            "src":this._selectSrcUid,
            "des":this._selectDesUid,
            "cost":this._selectCostDt
         };
         sendNotification(NoticeConst.CS_SPIRIT_HERITAGE_EXP,_loc2_);
      }
      
      private function onRadioBtnClick(param1:MouseEvent) : void
      {
         this._selectCostDt = param1.currentTarget.name;
      }
      
      private function setCostRadio() : void
      {
         var _loc1_:SpiritDataProxy = facade.retrieveProxy(SpiritDataProxy.NAME) as SpiritDataProxy;
         var _loc2_:String = _loc1_.getHeritageItemCost();
         var _loc3_:Array = _loc2_.split("|");
         var _loc4_:int = int(_loc3_[0]);
         var _loc5_:int = int(_loc3_[1]);
         var _loc6_:int = int(MainData.getInstance().bagData.userBag.numItems(int(_loc4_)));
         var _loc7_:int = _loc1_.getHeritageGoldCost();
         this.view.midPane.setRadioData(_loc4_,_loc5_,_loc6_,_loc7_);
      }
      
      private function showHandler(param1:Object) : void
      {
         checkDataAvialable(this.checkOver);
      }
      
      private function checkOver() : void
      {
         var _loc1_:SpiritDataProxy = facade.retrieveProxy(SpiritDataProxy.NAME) as SpiritDataProxy;
         var _loc2_:Array = _loc1_.getForestSpiritList();
         this.view.leftList.setData(_loc2_,Globalization.getString("spirit.70"));
         this.view.rightList.setData(_loc2_,Globalization.getString("spirit.71"));
         this.view.midPane.clearSelect();
         this.setCostRadio();
      }
      
      private function closeHandler() : void
      {
      }
      
      override public function onRegister() : void
      {
         AppFacade.instance.registerMultiCommand(SpiritHeritageCommand,NoticeConst.SC_SPIRIT_EQUIP,NoticeConst.CS_SPIRIT_HERITAGE_EXP);
      }
      
      override public function onRemove() : void
      {
         AppFacade.instance.removeMultiCommand(NoticeConst.SC_SPIRIT_EQUIP,NoticeConst.CS_SPIRIT_HERITAGE_EXP);
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().spiritGroupData];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = null;
         var _loc3_:SpiritDataProxy = null;
         var _loc4_:String = null;
         var _loc5_:String = null;
         _loc2_ = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.SC_SPIRIT_HERITAGE_EXP:
               _loc3_ = facade.retrieveProxy(SpiritDataProxy.NAME) as SpiritDataProxy;
               _loc4_ = String(_loc2_.src);
               _loc5_ = String(_loc2_.des);
               this.view.midPane.setLeftSpirit(_loc3_.getSpiritDataByUid(_loc4_));
               this.view.midPane.setRightSpirit(_loc3_.getSpiritDataByUid(_loc5_));
               this.setCostRadio();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_SPIRIT_HERITAGE_EXP];
      }
   }
}

