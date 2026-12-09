package game.modules.formation.proxy
{
   import game.data.MainData;
   import game.data.formation.FormationData;
   import game.data.formation.FormationManager;
   import game.modules.formation.commands.CommandsType;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class FormationNetProxy extends Proxy
   {
      
      public static const NAME:String = "game.modules.formation.proxy.FormationNetProxy";
      
      private var _type:String = "";
      
      public function FormationNetProxy(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      public function set type(param1:String) : void
      {
         this._type = param1;
      }
      
      public function upGrade(param1:int) : void
      {
         var _loc2_:FormationData = MainData.getInstance().ownFormationsData.getFormationDataByID(param1);
         var _loc3_:int = FormationManager.getFormationCostByID(_loc2_.upGradeTableID).getNeedExperenceByFormationLv(_loc2_.level + 1);
         var _loc4_:Boolean = Boolean(MainData.getInstance().userData.experience_num >= _loc3_);
         var _loc5_:int = FormationManager.getFormationCostByID(_loc2_.upGradeTableID).getNeedUserLevelByFormationLv(_loc2_.level + 1);
         var _loc6_:Boolean = Boolean(_loc5_ <= MainData.getInstance().groupData.roleModle.level);
         if((_loc6_) && !_loc4_)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("formation.12"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         if(!_loc6_ && _loc4_)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("formation.13"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         if(!_loc6_ && !_loc4_)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("formation.14"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_FORMATION_UPLV,this.upGrade_Handler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_FORMATION_UPLV,new SocketCallback(NetConst.RE_FORMATION_UPLV,[param1]),param1);
      }
      
      private function upGrade_Handler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:FormationData = null;
         var _loc4_:int = 0;
         if(param1.data != "err")
         {
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = MainData.getInstance().ownFormationsData.getFormationDataByID(_loc2_);
            _loc4_ = FormationManager.getFormationCostByID(_loc3_.upGradeTableID).getNeedExperenceByFormationLv(_loc3_.level + 1);
            MainData.getInstance().ownFormationsData.getFormationDataByID(_loc2_).level = MainData.getInstance().ownFormationsData.getFormationDataByID(_loc2_).level + 1;
            MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num - _loc4_;
            sendNotification(NoticeConst.SC_FORMATION_INCREASELV,_loc2_,this._type);
            if(this._type == CommandsType.COPY_FORMATION)
            {
               sendNotification(NoticeConst.SHOW_EFFECT_MC,{
                  "mc":"UpLevelMC",
                  "module":ModuleName.COPY_ARMY
               });
            }
            else if(this._type == "towerfight")
            {
               sendNotification(NoticeConst.SHOW_EFFECT_MC,{
                  "mc":"UpLevelMC",
                  "module":ModuleName.module_tower_fight
               });
            }
            else
            {
               sendNotification(NoticeConst.SHOW_EFFECT_MC,{
                  "mc":"UpLevelMC",
                  "module":ModuleName.module_Formation
               });
            }
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("formation.19"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
      }
      
      public function useFormation(param1:Object) : void
      {
         if(!MainData.getInstance().ownFormationsData.getFormationDataByID(param1.fid).hasHero())
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("formation.20"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_FORMATION_USE,this.useFormation_Handler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_FORMATION_USE,new SocketCallback(NetConst.RE_FORMATION_USE,[param1.fid]),param1.fid,param1.formations);
      }
      
      private function useFormation_Handler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc5_:Array = null;
         var _loc6_:Array = null;
         var _loc7_:int = 0;
         if(param1.data == "ok")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("formation.21"),
               "textFormat":TextFormatLib.format_0x00FF00_12px
            });
            _loc2_ = MainData.getInstance().userData.cur_formation;
            _loc3_ = MainData.getInstance().ownFormationsData.getFormationDataByID(_loc2_).heroList;
            MainData.getInstance().userData.cur_formation = (param1.callbackParames as Array)[0];
            _loc4_ = MainData.getInstance().userData.cur_formation;
            _loc5_ = MainData.getInstance().ownFormationsData.getFormationDataByID(_loc4_).heroList;
            _loc6_ = _loc5_.slice();
            for each(_loc7_ in _loc3_)
            {
               if(_loc6_.indexOf(_loc7_) == -1)
               {
                  _loc6_.push(_loc7_);
               }
            }
            sendNotification(NoticeConst.SC_USE_FORMATION,_loc6_);
         }
      }
      
      public function updateFormation(param1:Object) : void
      {
         var filterFun:Function;
         var heros:Array = null;
         var data:Object = param1;
         if(data.fid == MainData.getInstance().userData.cur_formation)
         {
            filterFun = function(param1:*, param2:int, param3:Array):Boolean
            {
               return param1 != 0;
            };
            heros = data.formations.filter(filterFun);
            if(heros.length == 0)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("formation.20"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return;
            }
         }
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_FORMATION_CHANGEFORMATION,this.updateFormation_Handler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_FORMATION_CHANGEFORMATION,new SocketCallback(NetConst.RE_FORMATION_CHANGEFORMATION,[data]),data.fid,data.formations,data.benchId);
      }
      
      private function updateFormation_Handler(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:FormationData = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:Vector.<int> = null;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         if(param1.data == "ok")
         {
            _loc2_ = (param1.callbackParames as Array)[0];
            _loc3_ = MainData.getInstance().ownFormationsData.getFormationDataByID(_loc2_.fid);
            _loc4_ = int(_loc2_.benchId);
            MainData.getInstance().ownFormationsData.benchId[_loc2_.fid] = int(_loc2_.benchId);
            if(MainData.getInstance().userData.cur_formation == int(_loc2_.fid))
            {
               _loc5_ = int(_loc3_.heroList.length);
               _loc6_ = Vector.<int>(_loc2_.formations);
               _loc7_ = 0;
               while(_loc7_ < _loc5_)
               {
                  if(_loc6_.indexOf(int(_loc3_.heroList[_loc7_])) == -1)
                  {
                     break;
                  }
                  _loc7_++;
               }
               _loc8_ = int(_loc3_.heroList[_loc7_]);
               _loc3_.heroList = _loc2_.formations;
               sendNotification(NoticeConst.FRESH_HERO_FORMATION_UPDATE,_loc8_);
            }
            else
            {
               _loc3_.heroList = _loc2_.formations;
            }
            sendNotification(NoticeConst.SC_FORMATION_UPDATE,_loc2_.fid,this._type);
         }
      }
      
      public function getCDEndTime() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_FORMATION_GETCDENDTIME,this.updateCDTime_Handler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_FORMATION_GETCDENDTIME,new SocketCallback(NetConst.RE_FORMATION_GETCDENDTIME));
      }
      
      private function updateCDTime_Handler(param1:SocketDataEvent) : void
      {
         if(param1.error == "ok")
         {
            MainData.getInstance().ownFormationsData.cdEndTime = int(param1.data);
         }
      }
      
      public function updateCardFormation(param1:Array) : void
      {
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).regCallback(NetConst.CS_CARDFORMATION_UPDATE,this.updateCardFormationHandler);
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).sendMessage(NetConst.CS_CARDFORMATION_UPDATE,new SocketCallback(NetConst.CS_CARDFORMATION_UPDATE),param1);
      }
      
      private function updateCardFormationHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).removeCallback(NetConst.CS_CARDFORMATION_UPDATE,this.updateCardFormationHandler);
         if(param1.data.success)
         {
            sendNotification(NoticeConst.SC_CARDFORMATION_READY);
         }
      }
   }
}

