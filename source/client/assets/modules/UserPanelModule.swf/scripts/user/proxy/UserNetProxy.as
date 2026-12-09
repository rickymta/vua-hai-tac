package user.proxy
{
   import game.Environment;
   import game.data.MainData;
   import game.data.group.HeroDetailData;
   import game.data.skill.SkillInfoADT;
   import game.data.user.RolesManager;
   import game.items.framework.items.FashionDress;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import game.rooms.RoomsLib;
   import game.xmlParsers.user.VIPData;
   import game.xmlParsers.user.VIPManager;
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class UserNetProxy extends Proxy
   {
      
      public static const NAME:String = "pet.mvc.proxy.UserNetProxy";
      
      public function UserNetProxy(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      public function getBuyBloodPerBelly() : int
      {
         var _loc1_:int = 0;
         if(MainData.getInstance().shipData.getRoomByRoomClass(RoomsLib.HOSPITAL_ROOM))
         {
            _loc1_ = int(MainData.getInstance().shipData.getRoomByRoomClass(RoomsLib.HOSPITAL_ROOM).level);
            return Math.max(Math.floor(_loc1_ / 3),Environment.BLOOD_PER_BELLY);
         }
         return Environment.BLOOD_PER_BELLY;
      }
      
      public function buyBlood(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_USER_BUY_BLOOD,this.buyBloodHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_USER_BUY_BLOOD,new SocketCallback(NetConst.RE_USER_BUY_BLOOD,[param1]),param1);
      }
      
      private function buyBloodHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_USER_BUY_BLOOD,this.buyBloodHandler);
         if(param1.data == "ok")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("user.37"),
               "textFormat":TextFormatLib.format_0x00FF00_12px
            });
            _loc2_ = int(param1.callbackParames[0]);
            MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num - Math.ceil(_loc2_ / this.getBuyBloodPerBelly());
            MainData.getInstance().userData.blood_package = MainData.getInstance().userData.blood_package + _loc2_;
         }
      }
      
      public function buyExecution(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_USER_BUY_EXECUTION,this.buyExecutionHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_USER_BUY_EXECUTION,new SocketCallback(NetConst.RE_USER_BUY_EXECUTION,[param1]),param1);
      }
      
      private function buyExecutionHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:VIPData = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_USER_BUY_EXECUTION,this.buyExecutionHandler);
         if(param1.data == "ok")
         {
            _loc2_ = int(param1.callbackParames[0]);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("user.38"),_loc2_),
               "textFormat":TextFormatLib.format_0x00FF00_12px
            });
            _loc3_ = VIPManager.instance.getVIPDataByVIP(MainData.getInstance().userData.vip);
            MainData.getInstance().userData.today_buy_execution_num = MainData.getInstance().userData.today_buy_execution_num + _loc2_;
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc3_.getBuyExecutionNeedGold(_loc2_);
            MainData.getInstance().userData.cur_execution = MainData.getInstance().userData.cur_execution + _loc2_;
         }
         else if(param1.data == "overflow")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("user.44"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
      }
      
      public function getGiftByCode(param1:String) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_REWARD_GETGIFTBYCODE,this.getGiftByCodeHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_REWARD_GETGIFTBYCODE,new SocketCallback(NetConst.RE_REWARD_GETGIFTBYCODE),param1);
      }
      
      private function getGiftByCodeHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:String = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_REWARD_GETGIFTBYCODE,this.getGiftByCodeHandler);
         if(Boolean(param1.data.hasOwnProperty("reward")) && Boolean(param1.data.reward.length == 0) && Boolean(param1.data.hasOwnProperty("info")))
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":param1.data.info,
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         if(param1.data.ret == "ok")
         {
            _loc2_ = "<font color=\'#fff600\'>" + Globalization.getString("user.55") + param1.data.info + "</font>";
            param1.data.reward.belly && (MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + int(param1.data.reward.belly));
            _loc2_ = _loc2_ + ("\n<font color=\'#ffffff\'>" + Globalization.getString("copy.69") + param1.data.reward.belly + "</font>");
            param1.data.reward.belly && (_loc2_);
            param1.data.reward.experience && (MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num + int(param1.data.reward.experience));
            _loc2_ = _loc2_ + ("\n<font color=\'#ffffff\'>" + Globalization.getString("copy.68") + param1.data.reward.experience + "</font>");
            param1.data.reward.experience && (_loc2_);
            param1.data.reward.gold && (MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num + int(param1.data.reward.gold));
            _loc2_ = _loc2_ + ("\n<font color=\'#fff600\'>" + Globalization.getString("copy.78") + param1.data.reward.gold + "</font>");
            param1.data.reward.gold && (_loc2_);
            param1.data.reward.execution && (MainData.getInstance().userData.cur_execution = MainData.getInstance().userData.cur_execution + int(param1.data.reward.execution));
            _loc2_ = _loc2_ + ("\n<font color=\'#ffffff\'>" + Globalization.getString("copy.79") + param1.data.reward.execution + "</font>");
            param1.data.reward.execution && (_loc2_);
            _loc2_ = _loc2_ + ("\n<font color=\'#00a8ff\'>" + Globalization.getString("user.51") + "</font>");
            param1.data.reward.grid && (_loc2_);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc2_,
               "textFormat":TextFormatLib.format_0x00FF00_14px,
               "runTime":4
            });
         }
         else if(param1.data.ret == "1")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("user.52"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
         else if(param1.data.ret == "2")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("user.53"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
         else if(param1.data.ret == "3")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("user.54"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
         else if(param1.data.ret == "4")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("user.54"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
         else if(param1.data.ret == "0")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("user.54"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
         else if(param1.data.ret == "5")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("user.52"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
      }
      
      public function changeName(param1:int, param2:String, param3:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_CHANGE_USERNAME,this.changeNameBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_CHANGE_USERNAME,new SocketCallback(NetConst.RE_CHANGE_USERNAME,[param2,param3,param1]),param1,param2);
      }
      
      private function changeNameBack(param1:SocketDataEvent) : void
      {
         var _loc5_:String = null;
         var _loc6_:* = undefined;
         var _loc7_:Item = null;
         var _loc2_:String = param1.callbackParames[0];
         var _loc3_:int = int(param1.callbackParames[1]);
         var _loc4_:int = int(param1.callbackParames[2]);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_CHANGE_USERNAME,this.changeNameBack);
         if(param1.data != "err")
         {
            if(param1.data == "duplication")
            {
               _loc5_ = Globalization.getString("changeName.16");
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":_loc5_,
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            if(param1.data == "invalid_char")
            {
               _loc5_ = Globalization.getString("changeName.17");
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":_loc5_,
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            MainData.getInstance().userData.uname = _loc2_;
            MainData.getInstance().groupData.roleModle.name = _loc2_;
            if(_loc4_ == 1)
            {
               for(_loc6_ in param1.data)
               {
                  _loc7_ = ItemFactory.creatItem(param1.data[_loc6_]);
                  MainData.getInstance().bagData.getBagByGridIndex(_loc6_).addGrid(_loc6_,_loc7_);
               }
            }
            else
            {
               MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc3_;
            }
            sendNotification(NoticeConst.CHANGE_NAME_BACK);
         }
         else
         {
            _loc5_ = Globalization.getString("changeName.18");
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc5_,
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      public function userChangeRole(param1:Object) : void
      {
         var _loc2_:int = int(RolesManager.instance.getUserHeroTID(int(param1)));
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_CHANGE_CHANGEMASTERHEROHTID,this.userChangeRoleHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_CHANGE_CHANGEMASTERHEROHTID,new SocketCallback(NetConst.RE_CHANGE_CHANGEMASTERHEROHTID,[param1]),_loc2_);
      }
      
      private function userChangeRoleHandler(param1:SocketDataEvent) : void
      {
         var bagInfo:Object = null;
         var grid:* = undefined;
         var id:int = 0;
         var mainId:int = 0;
         var oldHtid:int = 0;
         var model:HeroDetailData = null;
         var oldSkill:int = 0;
         var skillKill:int = 0;
         var htid:int = 0;
         var key:String = null;
         var typeStr:String = null;
         var typeNewStr:String = null;
         var skillXml:XMLList = null;
         var nomalSkill:int = 0;
         var killSkill:int = 0;
         var nomalSkillArr:Vector.<SkillInfoADT> = null;
         var i:int = 0;
         var killSkillArr:Vector.<SkillInfoADT> = null;
         var j:int = 0;
         var sexInt:int = 0;
         var dressXml:XMLList = null;
         var item:Item = null;
         var newSkill:int = 0;
         var skill:SkillInfoADT = null;
         var newKillSkill:int = 0;
         var e:SocketDataEvent = param1;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_CHANGE_CHANGEMASTERHEROHTID,this.userChangeRoleHandler);
         if(e.error == "ok")
         {
            bagInfo = e.data.baginfo;
            for(grid in bagInfo)
            {
               item = ItemFactory.creatItem(bagInfo[grid]);
               MainData.getInstance().bagData.setGridItem(grid,item);
            }
            id = int(e.callbackParames[0]);
            mainId = int(MainData.getInstance().groupData.roleModle.hid);
            oldHtid = int(MainData.getInstance().groupData.roleModle.htid);
            model = MainData.getInstance().groupData.indexHeroByid(mainId);
            oldSkill = int(model.skillInfo.nomalSkill.id);
            skillKill = int(model.skillInfo.killSkill.id);
            htid = int(RolesManager.instance.getUserHeroTID(id));
            model.soulTransferTo(htid);
            model.name = MainData.getInstance().userData.uname.toString();
            MainData.getInstance().userData.utid = id;
            for(key in e.data.newdressitem)
            {
               item = ItemFactory.creatItem(e.data.newdressitem[key],true);
               model.setDress(item as FashionDress);
            }
            typeStr = "role_" + oldHtid.toString();
            typeNewStr = "role_" + htid.toString();
            skillXml = XmlManager.role_change_item.children().(@type == 4);
            nomalSkill = this.getSkill(skillXml,typeStr,typeNewStr,oldSkill);
            killSkill = this.getKillSkill(skillXml,typeStr,typeNewStr,skillKill);
            model.changeNormalSkill(nomalSkill);
            model.emquipSkill(killSkill);
            nomalSkillArr = new Vector.<SkillInfoADT>();
            i = 0;
            while(i < model.learnedNormalSkills.length)
            {
               newSkill = this.getSkill(skillXml,typeStr,typeNewStr,model.learnedNormalSkills[i].id);
               skill = new SkillInfoADT();
               skill.id = newSkill;
               nomalSkillArr.push(skill);
               i++;
            }
            model.learnedNormalSkills = nomalSkillArr;
            killSkillArr = new Vector.<SkillInfoADT>();
            j = 0;
            while(j < model.learnedRageSkillList.length)
            {
               newKillSkill = this.getKillSkill(skillXml,typeStr,typeNewStr,model.learnedRageSkillList[j].id);
               model.learnedRageSkillList[j].id = newKillSkill;
               killSkillArr.push(model.learnedRageSkillList[j]);
               j++;
            }
            model.learnedRageSkillList = killSkillArr;
            sexInt = int(RolesManager.instance.getRoleSexByID(id));
            if(sexInt == 1)
            {
               if(MainData.getInstance().titeList.hasTitle(97))
               {
                  if(MainData.getInstance().titeList.isEquipTitle(97))
                  {
                     MainData.getInstance().titeList.changeTitle(97,96);
                     MainData.getInstance().titeList.setTitle(0,96);
                     MainData.getInstance().userData.title = 96;
                  }
                  else
                  {
                     MainData.getInstance().titeList.changeTitle(97,96);
                  }
               }
            }
            else if(MainData.getInstance().titeList.hasTitle(96))
            {
               if(MainData.getInstance().titeList.isEquipTitle(96))
               {
                  MainData.getInstance().titeList.changeTitle(96,97);
                  MainData.getInstance().titeList.setTitle(0,97);
                  MainData.getInstance().userData.title = 97;
               }
               else
               {
                  MainData.getInstance().titeList.changeTitle(96,97);
               }
            }
            dressXml = XmlManager.role_change_item.children().(@type == 1);
            MainData.getInstance().userData.imageDress = this.getDress(dressXml,typeStr,typeNewStr);
            sendNotification(NoticeConst.SC_USERROLE_CHANGE,id);
         }
      }
      
      public function getDress(param1:XMLList, param2:String, param3:String) : Array
      {
         var _loc6_:int = 0;
         var _loc7_:Array = null;
         var _loc4_:Array = [];
         var _loc5_:int = 0;
         while(_loc5_ < param1.length())
         {
            _loc6_ = int(param1[_loc5_].attribute(param2));
            _loc7_ = MainData.getInstance().userData.imageDress;
            if(_loc7_.length != 0)
            {
               if(_loc6_ == int(_loc7_[0].template_id))
               {
                  _loc4_.push(int(param1[_loc5_].attribute(param3)));
               }
            }
            _loc5_++;
         }
         return _loc4_;
      }
      
      public function getKillSkill(param1:XMLList, param2:String, param3:String, param4:int) : int
      {
         var _loc7_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         while(_loc6_ < param1.length())
         {
            _loc7_ = int(param1[_loc6_].attribute(param2));
            if(_loc7_ == param4)
            {
               _loc5_ = int(param1[_loc6_].attribute(param3));
            }
            _loc6_++;
         }
         return _loc5_;
      }
      
      public function getSkill(param1:XMLList, param2:String, param3:String, param4:int) : int
      {
         var _loc7_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         while(_loc6_ < param1.length())
         {
            _loc7_ = int(param1[_loc6_].attribute(param2));
            if(_loc7_ == param4)
            {
               _loc5_ = int(param1[_loc6_].attribute(param3));
            }
            _loc6_++;
         }
         return _loc5_;
      }
   }
}

