package bloodwar.mediator
{
   import bloodwar.compent.BloodWarSelectItem;
   import bloodwar.event.BloodWarEvent;
   import bloodwar.proxy.BloodWarProxy;
   import bloodwar.view.BloodWarSelectWindow;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.manager.ParaEvent;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class BloodWarSelectMediator extends PirateMediator
   {
      
      public static var NAME:String = "BloodWarSelectMediator";
      
      private var _ui:BloodWarSelectWindow;
      
      private var _clickIndex:int;
      
      public function BloodWarSelectMediator(param1:String = null, param2:Object = null)
      {
         super(NAME,param2);
         this._ui = param2 as BloodWarSelectWindow;
         this._ui.addEventListener(BloodWarEvent.BLOOD_SELECT_ITEM_CLICK,this.requestFight);
         this._ui.skipFight.addEventListener(MouseEvent.CLICK,this.onSkipFight);
         this._ui.addEventListener("BLOODWAR_SELECT_EFFECT1_OVER",this.onEffectOver);
         this._ui.showHander = this.showHander;
         this._ui.doEffectdEnd = this.onEffectOver;
      }
      
      protected function onSkipFight(param1:MouseEvent) : void
      {
         var _loc2_:BloodWarProxy = this.facade.retrieveProxy(BloodWarProxy.NAME) as BloodWarProxy;
         _loc2_.skipFight = !_loc2_.skipFight;
         this._ui.skipFight.isCheck = _loc2_.skipFight;
      }
      
      protected function onEffectOver(param1:Object) : void
      {
         this.doClick(param1);
      }
      
      private function showHander(param1:Object) : void
      {
         var nextAllocaLevel:int;
         var nextRewardLevel:int;
         var i:int;
         var cur:BloodWarSelectItem = null;
         var me:Boolean = false;
         var obj:Object = null;
         var icon:String = null;
         var data:Object = param1;
         var proxy:BloodWarProxy = this.facade.retrieveProxy(BloodWarProxy.NAME) as BloodWarProxy;
         proxy.windowMustOpen = true;
         this._ui.skipFight.isCheck = proxy.skipFight;
         this._ui.txt1.text = "";
         nextAllocaLevel = proxy.findNextAllocaLevel();
         nextRewardLevel = proxy.findNextRewardLevel();
         if(nextAllocaLevel != -1)
         {
            this._ui.txt1.text = StringUtil.substitute(Globalization.getString("bloodwar.38"),nextAllocaLevel - proxy.currentLevel + 1);
         }
         if(nextRewardLevel != -1)
         {
            if(this._ui.txt1.text != "")
            {
               this._ui.txt1.text += "   ";
            }
            this._ui.txt1.text += StringUtil.substitute(Globalization.getString("bloodwar.39"),nextRewardLevel - proxy.currentLevel + 1);
         }
         i = 0;
         for each(cur in this._ui.items)
         {
            obj = proxy.currentAmies[i];
            icon = String(XmlManager.armyConf.army.(@id == obj.armyId)[0].@iconBig);
            icon = UrlManager.getHeroUrl(icon);
            cur.setData(i,icon,proxy.starDic[obj.level]);
            i++;
         }
         me = Boolean(proxy.userDic[MainData.getInstance().userData.uid].leader);
         this._ui.txt2.text = me ? Globalization.getString("bloodwar.49") : Globalization.getString("bloodwar.66");
         this._ui.showLevel(proxy.currentLevel);
      }
      
      protected function requestFight(param1:ParaEvent) : void
      {
         var _loc2_:BloodWarProxy = this.facade.retrieveProxy(BloodWarProxy.NAME) as BloodWarProxy;
         var _loc3_:Object = _loc2_.userDic[MainData.getInstance().userData.uid];
         if(!_loc3_.leader)
         {
            return;
         }
         this._clickIndex = int(param1.para);
         sendNotification(NoticeConst.CS_BLOOD_WAR_START,this._clickIndex);
         this._ui.mouseChildren = this._ui.mouseEnabled = false;
      }
      
      protected function doClick(param1:Object) : void
      {
         var _loc2_:BloodWarProxy = this.facade.retrieveProxy(BloodWarProxy.NAME) as BloodWarProxy;
         sendNotification(NoticeConst.CS_BLOOD_WAR_START_A,param1);
         _loc2_.windowMustOpen = false;
         sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.BLOODY_SELECT_DIFFICULTY_WINDOW,ModuleParams.act_Close));
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.RE_BLOOD_WAR_INIT,NoticeConst.SC_BLOOD_WAR_NOTIFY,NoticeConst.SC_BLOOD_WAR_START,NoticeConst.BLOODWAR_SELECT_EFFECT1_OVER];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:BloodWarProxy = this.facade.retrieveProxy(BloodWarProxy.NAME) as BloodWarProxy;
         switch(param1.getName())
         {
            case NoticeConst.SC_BLOOD_WAR_NOTIFY:
               if(!(param1.getBody() is Array && param1.getBody()[0] == 1))
               {
                  return;
               }
               this._ui.showEffect({
                  "brid":param1.getBody()[1],
                  "index":param1.getBody()[2]
               });
               break;
            case NoticeConst.SC_BLOOD_WAR_START:
               sendNotification(NoticeConst.CS_BLOOD_WAR_NOTIFY,[1,param1.getBody().brid,param1.getBody().hardlv - 1]);
               break;
            case NoticeConst.BLOODWAR_SELECT_EFFECT1_OVER:
               this.doClick(param1.getBody());
         }
      }
      
      override public function onRemove() : void
      {
         this._ui = null;
         super.onRemove();
      }
   }
}

