package groupswitchmodule.mvc.view
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.manager.AssetManager;
   import game.mvc.NoticeConst;
   import groupswitchmodule.mvc.model.DataProxy;
   import groupswitchmodule.mvc.model.ServiceProxy;
   import groupswitchmodule.mvc.view.components.GroupIconComp;
   import groupswitchmodule.mvc.view.components.GroupSwitchWindowComp;
   import groupswitchmodule.mvc.view.utils.GL;
   import groupswitchmodule.mvc.view.utils.TextureName;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   import util.TextStyle;
   
   public class GroupSwitchWindowMediator extends PirateMediator implements IMediator
   {
      
      public static const NAME:String = "groupswitchmodule.mvc.view.GroupSwitchWindowMediator";
      
      private var _noteName:String;
      
      private var _noteBody:Object;
      
      public function GroupSwitchWindowMediator(param1:GroupSwitchWindowComp)
      {
         super(NAME,param1);
      }
      
      override public function onRegister() : void
      {
         this._serviceProxy.getConfig();
         checkDataAvialable(function():void
         {
            sendNotification(NoticeConst.GROUP_SWITCH_DATA_COMMON_READY);
         });
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.GROUP_SWITCH_DATA_READY,NoticeConst.GROUP_SWITCH_OK];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:MovieClip = null;
         this._noteName = param1.getName();
         this._noteBody = param1.getBody();
         switch(this._noteName)
         {
            case NoticeConst.GROUP_SWITCH_DATA_READY:
               this.win.setGroupIcon(this._dataProxy.dataVO.dataGroupInfo,MainData.getInstance().userData.group_id - 1);
               this.win.setInfo(Globalization.getString(GL.CHOOSE));
               this.win.initRadioButton(this._dataProxy.radioText());
               this.win.addEventListener(MouseEvent.CLICK,this._compMouseEvent);
               break;
            case NoticeConst.GROUP_SWITCH_OK:
               _loc2_ = AssetManager.getMc(TextureName.WORLD_SELECTGROUP_MC + MainData.getInstance().userData.group_id);
               sendNotification(NoticeConst.SHOWTIPS_MC,_loc2_);
               if(GameScene.getCurrentScene() == GameScene.PORT)
               {
                  sendNotification(NoticeConst.RETURN_GAMESCENE);
               }
               this.win.close();
         }
      }
      
      private function _compMouseEvent(param1:MouseEvent) : void
      {
         var btn:Sprite = null;
         var data:Array = null;
         var tip:String = null;
         var event:MouseEvent = param1;
         if(event.target is Sprite)
         {
            btn = event.target as Sprite;
            data = btn.name.split(TextStyle.CHAR_UNDERLINE);
            switch(event.type)
            {
               case MouseEvent.CLICK:
                  switch(data[0])
                  {
                     case GroupSwitchWindowComp.BTN_ICON:
                        this._dataProxy.dataVO.dataSelectGroup = data[1];
                        this.win.icons[0].selected = false;
                        this.win.icons[1].selected = false;
                        (btn as GroupIconComp).selected = true;
                        this.win.setInfo(this._dataProxy.dataVO.dataGroupInfo[this._dataProxy.dataVO.dataSelectGroup][1]);
                        break;
                     case GroupSwitchWindowComp.BTN_RADIO:
                        this._dataProxy.dataVO.dataSelectRadio = data[1];
                        break;
                     case GroupSwitchWindowComp.BTN_CONFIRM:
                        tip = this._dataProxy.check();
                        if(tip == "")
                        {
                           PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString(GL.CONFIRM),Globalization.getString(GL.GROUP + (70 + this._dataProxy.dataVO.dataSelectGroup + 1))),function():void
                           {
                              _serviceProxy.groupSwitch();
                           },null,0,true);
                        }
                        else
                        {
                           sendNotification(NoticeConst.POP_TEXT_TIPS,{
                              "text":tip,
                              "textFormat":TextFormatLib.format_0x00FF00_14px
                           });
                        }
                  }
            }
         }
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().bagData,MainData.getInstance().userData];
      }
      
      private function get _serviceProxy() : ServiceProxy
      {
         return facade.retrieveProxy(ServiceProxy.NAME) as ServiceProxy;
      }
      
      private function get _dataProxy() : DataProxy
      {
         return facade.retrieveProxy(DataProxy.NAME) as DataProxy;
      }
      
      public function get win() : GroupSwitchWindowComp
      {
         return viewComponent as GroupSwitchWindowComp;
      }
   }
}

