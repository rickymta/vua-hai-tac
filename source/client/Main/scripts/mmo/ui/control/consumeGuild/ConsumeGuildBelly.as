package mmo.ui.control.consumeGuild
{
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class ConsumeGuildBelly extends ConsumeGuildWindow
   {
      
      public function ConsumeGuildBelly(param1:String, param2:Function = null)
      {
         var _loc3_:String = Globalization.getString("tipsGuild.1") + param1;
         var _loc4_:String = Globalization.getString("tipsGuild.2");
         var _loc5_:String = Globalization.getString("tipsGuild.3");
         var _loc6_:String = Globalization.getString("tipsGuild.4");
         super(_loc3_,_loc4_,_loc5_,_loc6_,param2);
         this.guildBtn1.addEventListener(MouseEvent.CLICK,this.onClickBtnHandler);
         this.guildBtn2.addEventListener(MouseEvent.CLICK,this.onClickBtnHandler);
      }
      
      private function onClickBtnHandler(param1:MouseEvent) : void
      {
         var _loc2_:String = null;
         switch(param1.target)
         {
            case guildBtn1:
               _loc2_ = StringUtil.substitute(Globalization.getString("tipsGuild.5"));
               this.guildHandler(ModuleName.module_CaptainWin,OpenSwitchEnum.step6,_loc2_);
               break;
            case guildBtn2:
               _loc2_ = StringUtil.substitute(Globalization.getString("tipsGuild.6"));
               this.guildHandler(ModuleName.module_Kitchen,OpenSwitchEnum.step36,_loc2_);
         }
      }
      
      protected function guildHandler(param1:String, param2:int, param3:String) : void
      {
         if(!MainData.getInstance().openSwitchData.isAlreadyOpen(param2))
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":param3,
               "textFormat":TextFormatLib.format_0xFFFFFF_14px
            });
            return;
         }
         var _loc4_:ModuleParams = new ModuleParams(param1,ModuleParams.act_Open);
         if(PopUpCenter.containsWin(param1))
         {
            _loc4_.action = ModuleParams.act_Close;
         }
         AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,_loc4_);
         this.close();
      }
   }
}

