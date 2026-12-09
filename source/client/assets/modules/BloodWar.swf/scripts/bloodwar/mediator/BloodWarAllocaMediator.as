package bloodwar.mediator
{
   import bloodwar.compent.BloodWarAllocaItem;
   import bloodwar.event.BloodWarEvent;
   import bloodwar.proxy.BloodWarProxy;
   import bloodwar.view.BloodWarAllocaWindow;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class BloodWarAllocaMediator extends PirateMediator
   {
      
      public static var NAME:String = "BloodWarAllocaMediator";
      
      private var _ui:BloodWarAllocaWindow;
      
      public function BloodWarAllocaMediator(param1:String = null, param2:Object = null)
      {
         super(NAME,param2);
         this._ui = param2 as BloodWarAllocaWindow;
         this._ui.showHander = this.showHander;
         this._ui.addEventListener(BloodWarEvent.BLOOD_ALLOCA_ITEM_CLICK,this.onSelected);
         this._ui.allocaAllBtn.addEventListener(MouseEvent.CLICK,this.onAllocaAll);
         this._ui.skipFight.addEventListener(MouseEvent.CLICK,this.onSkipFight);
         this._ui.addEventListener("BloodWarAllocaItemClickRequestLock",this.onBloodWarAllocaItemClickRequestLock);
         this._ui.addEventListener(MouseEvent.CLICK,this.onClick1);
      }
      
      protected function onClick1(param1:MouseEvent) : void
      {
         1 + 1;
      }
      
      protected function onBloodWarAllocaItemClickRequestLock(param1:Event) : void
      {
         this._ui.mouseChildren = this._ui.mouseEnabled = false;
      }
      
      protected function onAllocaAll(param1:MouseEvent) : void
      {
         this._ui.mouseChildren = this._ui.mouseEnabled = false;
         var _loc2_:BloodWarProxy = this.facade.retrieveProxy(BloodWarProxy.NAME) as BloodWarProxy;
         _loc2_.allocaData = null;
         sendNotification(NoticeConst.CS_BLOOD_ALLOCA_ALL);
         var _loc3_:Point = new Point(this._ui.mouseX,this._ui.mouseY);
         sendNotification(NoticeConst.CS_BLOOD_WAR_ATTRIBUTE_EFFECT,{
            "from":this._ui.localToGlobal(_loc3_),
            "index":0,
            "viewType":0
         });
         sendNotification(NoticeConst.CS_BLOOD_WAR_ATTRIBUTE_EFFECT,{
            "from":this._ui.localToGlobal(_loc3_),
            "index":0,
            "viewType":1
         });
         sendNotification(NoticeConst.CS_BLOOD_WAR_ATTRIBUTE_EFFECT,{
            "from":this._ui.localToGlobal(_loc3_),
            "index":0,
            "viewType":2
         });
         sendNotification(NoticeConst.CS_BLOOD_WAR_ATTRIBUTE_EFFECT,{
            "from":this._ui.localToGlobal(_loc3_),
            "index":0,
            "viewType":3
         });
      }
      
      private function showHander(param1:Object) : void
      {
         var _loc5_:BloodWarAllocaItem = null;
         var _loc6_:Boolean = false;
         var _loc2_:Array = param1 as Array;
         var _loc3_:BloodWarProxy = this.facade.retrieveProxy(BloodWarProxy.NAME) as BloodWarProxy;
         _loc3_.windowMustOpen = true;
         this._ui.skipFight.isCheck = _loc3_.skipFight;
         var _loc4_:int = 0;
         for each(_loc5_ in this._ui.items)
         {
            _loc5_.setData(_loc4_,_loc2_[_loc4_]);
            _loc4_++;
         }
         _loc6_ = Boolean(_loc3_.userDic[MainData.getInstance().userData.uid].leader);
         this._ui.allocaAllBtn.visible = _loc6_ && _loc3_.showContinueState;
         this._ui.tipLab.text = _loc6_ ? "" : Globalization.getString("bloodwar.72");
         this._ui.mouseChildren = this._ui.mouseEnabled = true;
      }
      
      protected function onSkipFight(param1:MouseEvent) : void
      {
         var _loc2_:BloodWarProxy = this.facade.retrieveProxy(BloodWarProxy.NAME) as BloodWarProxy;
         _loc2_.skipFight = !_loc2_.skipFight;
         this._ui.skipFight.isCheck = _loc2_.skipFight;
      }
      
      protected function onSelected(param1:BloodWarEvent) : void
      {
         var _loc2_:BloodWarProxy = this.facade.retrieveProxy(BloodWarProxy.NAME) as BloodWarProxy;
         var _loc3_:Object = _loc2_.userDic[MainData.getInstance().userData.uid];
         if(!_loc3_.leader)
         {
            return;
         }
         sendNotification(NoticeConst.CS_BLOOD_WAR_ATTRIBUTE,param1.para.index);
         if(!_loc2_.showContinueState)
         {
            _loc2_.windowMustOpen = false;
            sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.BLOODY_ALLOCATION_STAR_WINDOW,ModuleParams.act_Close));
            this._ui.mouseChildren = this._ui.mouseEnabled = false;
         }
         var _loc4_:Point = new Point(this._ui.mouseX,this._ui.mouseY);
         sendNotification(NoticeConst.CS_BLOOD_WAR_ATTRIBUTE_EFFECT,{
            "from":this._ui.localToGlobal(_loc4_),
            "index":param1.para,
            "viewType":param1.para.viewType
         });
         this._ui.mouseChildren = this._ui.mouseEnabled = false;
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.BLOOD_WAR_ATTRIBUTE_REFRENSH,NoticeConst.SC_BLOOD_WAR_ATTRIBUTE];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:BloodWarProxy = this.facade.retrieveProxy(BloodWarProxy.NAME) as BloodWarProxy;
         switch(param1.getName())
         {
            case NoticeConst.BLOOD_WAR_ATTRIBUTE_REFRENSH:
               this.showHander(param1.getBody());
               break;
            case NoticeConst.SC_BLOOD_WAR_ATTRIBUTE:
               this._ui.mouseChildren = this._ui.mouseEnabled = true;
         }
      }
      
      override public function onRemove() : void
      {
         this._ui = null;
         super.onRemove();
      }
   }
}

