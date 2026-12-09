package game.modules.guildClub.view
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.manager.XmlManager;
   import game.modules.guildClub.FeastUtil;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISprite;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class ConfigFeastWindowMediator extends Mediator
   {
      
      public static const NAME:String = "ConfigFeastWindowMediator";
      
      private var _view:ConfigFeastWindow;
      
      private var _surplusNum:int;
      
      public function ConfigFeastWindowMediator(param1:String = null, param2:Object = null)
      {
         super(NAME,param2);
         this._view = param2 as ConfigFeastWindow;
         this._view.btnClose.addEventListener(MouseEvent.CLICK,this.mouseClickClose);
         this._view.btnNo.addEventListener(MouseEvent.CLICK,this.mouseClickClose);
         this._view.btnTime.addEventListener(MouseEvent.CLICK,this.clickTime);
         this._view.btnOk.addEventListener(MouseEvent.CLICK,this.clickOk);
         this._view.showHander = this.show;
      }
      
      private function show(param1:Object) : void
      {
         MainData.getInstance().guildData.updateData(param1);
         param1.guildboss_starttime = TimeManager.setTimezoneOffset(param1.guildboss_starttime * 1000).time / 1000;
         this._surplusNum = param1.guildboss_count;
         var _loc2_:Boolean = param1.role_type != 0;
         this._view.btnTime.enabled = true;
         this._view.bossBox.text = StringUtil.substitute(Globalization.getString("Globalization.405"),param1.guildboss_count);
         this._view.selectTips.visible = false;
         if(FeastUtil.isSetWillStart(param1.last_banquet_time))
         {
            this._view.lblstate.text = Globalization.getString("Gl.4");
            this._view.btnOk.visible = false;
            this._view.btnNo.visible = false;
            this._view.btnClose.visible = true;
            this._view.btnTime.enabled = false;
            this._view.setTime(FeastUtil.getConfigFeastTime(param1.last_banquet_time));
            this._view.bossBox.enabled = false;
            if(param1.guildboss_isset != 0)
            {
               this._view.setGuildDefendTime(param1.guildboss_starttime * 1000);
               this._view.bossBox.isCheck = true;
            }
            else
            {
               this.setGuildDefendBossTime(int(param1.guildboss_count));
               this._view.bossBox.isCheck = false;
            }
         }
         else if(FeastUtil.isAlreadyFeast(param1.last_banquet_time))
         {
            this._view.lblstate.text = Globalization.getString("Gl.5");
            this._view.btnOk.visible = false;
            this._view.btnNo.visible = false;
            this._view.btnClose.visible = true;
            this._view.btnTime.enabled = false;
            this._view.setTime(FeastUtil.getConfigFeastTime(param1.last_banquet_time));
            this._view.bossBox.isCheck = true;
            this._view.bossBox.enabled = false;
            this._view.bossBox.text = StringUtil.substitute(Globalization.getString("Globalization.405"),param1.guildboss_count);
            if(param1.guildboss_isset != 0)
            {
               this._view.setGuildDefendTime(param1.guildboss_starttime * 1000);
               this._view.bossBox.isCheck = true;
            }
            else
            {
               this.setGuildDefendBossTime(int(param1.guildboss_count));
               this._view.bossBox.isCheck = false;
            }
         }
         else
         {
            this._view.lblstate.text = Globalization.getString("Gl.170");
            this._view.btnTime.enabled = true;
            this._view.bossBox.enabled = false;
            this._view.bossBox.isCheck = false;
            this._view.setTime(0);
            this.setGuildDefendBossTime(int(param1.guildboss_count));
            if(_loc2_)
            {
               this._view.btnOk.visible = true;
               this._view.btnNo.visible = true;
               this._view.btnClose.visible = false;
            }
            else
            {
               this._view.btnOk.visible = false;
               this._view.btnNo.visible = false;
               this._view.btnClose.visible = true;
            }
         }
         if(!_loc2_)
         {
            this._view.btnTime.enabled = false;
         }
         var _loc3_:int = param1.banquet_level * 25 + 250;
         this._view.lblLevel.text = StringUtil.substitute(Globalization.getString("Globalization.345"),param1.banquet_level);
         this._view.lblAward.text = StringUtil.substitute(Globalization.getString("Globalization.346"),param1.banquet_level / 5 + 2 >> 0,_loc3_);
      }
      
      private function setGuildDefendBossTime(param1:int) : void
      {
         if(param1 <= 0)
         {
            this._view.lbl8Value.text = Globalization.getString("Globalization.428");
         }
         else
         {
            this._view.lbl8Value.text = Globalization.getString("Globalization.426");
         }
      }
      
      private function clickTime(param1:MouseEvent) : void
      {
         var _loc2_:ModuleParams = new ModuleParams(ModuleName.module_ConfigFeastTimes);
         _loc2_.isCenter = true;
         sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
      }
      
      private function mouseClickClose(param1:MouseEvent) : void
      {
         this._view.close();
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.GUILD_SELECTTIME];
      }
      
      private function clickOk(param1:Event) : void
      {
         var tips:String;
         var event:Event = param1;
         if(this._view.selectTime == 0)
         {
            facade.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Globalization.347")});
            return;
         }
         if(this._view.selectTime - TimeManager.getInstance().getTime() < 10 * 60 * 1000 || this._view.selectTime < TimeManager.getInstance().getTime() || TimeManager.getInstance().checkTimeRange(3,20,0,4,0,0))
         {
            facade.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Globalization.348")});
            this._view.setTime(0);
            return;
         }
         tips = "";
         if(this._view.bossBox.isCheck)
         {
            tips = StringUtil.substitute(Globalization.getString("Globalization.406"),this._view.lblTimes.text) + "," + StringUtil.substitute(Globalization.getString("Globalization.407"),this._view.lbl8Value.text);
         }
         else
         {
            tips = StringUtil.substitute(Globalization.getString("Globalization.406"),this._view.lblTimes.text);
         }
         PopUpCenter.confirmWin2(tips,function():void
         {
            var _loc1_:Number = TimeManager.reSetTimezoneOffset(_view.selectTime).time / 1000;
            sendNotification(NoticeConst.CS_GUILD_HOLDBANQUET,{
               "time":_loc1_,
               "check":_view.bossBox.isCheck
            });
            _view.close();
         },null,Globalization.getString("Gl.161"),Globalization.getString("Globalization.408"),true);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:XML = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:String = null;
         var _loc6_:String = null;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc10_:Date = null;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         switch(param1.getName())
         {
            case NoticeConst.GUILD_SELECTTIME:
               this._view.setTime(param1.getBody() as Number);
               this._view.selectTips.visible = true;
               _loc2_ = XmlManager.getXml("guildboss").children()[0];
               _loc3_ = int(_loc2_.@needLevel);
               _loc4_ = int(_loc2_.@joinTime);
               _loc5_ = String(_loc2_.@boosTime).substr(0,2);
               _loc6_ = StringUtil.substitute(Globalization.getString("Globalization.425"),_loc3_,_loc4_,_loc5_);
               this._view.selectTips.setToolTip(_loc6_,UISprite.LEFT_BOTTOM);
               if(this._surplusNum <= 0)
               {
                  return;
               }
               if(MainData.getInstance().guildData.guild_level < _loc3_)
               {
                  return;
               }
               _loc7_ = TimeManager.getInstance().getTime();
               _loc8_ = MainData.getInstance().guildData.join_guild_time;
               _loc8_ = _loc8_ + _loc4_ * 24 * 60 * 60 * 1000;
               _loc9_ = TimeManager.getDiffTime(_loc8_,_loc7_);
               if(_loc9_ < 0)
               {
                  return;
               }
               _loc10_ = new Date(_loc7_);
               _loc10_.hours = int(_loc5_);
               _loc10_.minutes = int(String(_loc2_.@boosTime).substr(2,4));
               _loc10_.seconds = int(String(_loc2_.@boosTime).substr(4,6));
               if(Number(param1.getBody()) > _loc10_.time - 1000)
               {
                  return;
               }
               this._view.selectTips.unSetToolTip();
               this._view.selectTips.visible = false;
               this._view.bossBox.enabled = true;
               _loc11_ = int(_loc2_.@permitTime) * 60 * 1000;
               _loc12_ = param1.getBody() as Number;
               _loc12_ = _loc12_ + _loc11_;
               this._view.setGuildDefendTime(_loc12_);
         }
      }
   }
}

