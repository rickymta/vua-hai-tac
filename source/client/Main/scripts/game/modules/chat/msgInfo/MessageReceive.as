package game.modules.chat.msgInfo
{
   import flash.events.EventDispatcher;
   import flash.utils.ByteArray;
   import game.data.MainData;
   import game.data.group.HeroDataUtil;
   import game.data.user.RolesManager;
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.items.framework.interfaces.IBasicInterface;
   import game.manager.XmlManager;
   import game.modules.chat.text.TextLayoutManager;
   import game.modules.user.UserBaseInfoGroup;
   import game.modules.worldboss.data.BossInfo;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.xmlParsers.achievement.AchievementManager;
   import game.xmlParsers.copy.CopyManager;
   import game.xmlParsers.treasure.TreasureManager;
   import game.xmlParsers.worldRes.WorldResManager;
   import mmo.ext.color.ColorLib;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.NameTools;
   
   public class MessageReceive extends EventDispatcher
   {
      
      private var _achievement:String;
      
      private var _lifeCircle:uint;
      
      private var _messageText:String;
      
      private var _senderID:uint;
      
      private var _senderName:String;
      
      private var _sendTime:Date;
      
      private var _channel:String;
      
      private var _sex:String;
      
      private var _recieveSex:String;
      
      private var _receiver:String;
      
      private var _senderServerName:String;
      
      private var _data:Object;
      
      public var startTime:Number;
      
      private var _sender_utype:int;
      
      private var _showFace:int;
      
      public function MessageReceive(param1:Object)
      {
         super();
         if(!param1)
         {
            return;
         }
         this._data = param1;
         var _loc2_:Object = param1.message_text;
         if(_loc2_ is String)
         {
            this._messageText = param1.message_text;
         }
         else
         {
            this._messageText = this.getMessageContent(param1);
         }
         this._senderID = param1.sender_uid;
         if(this._senderID != 0 && this._senderID == MainData.getInstance().userData.uid)
         {
            this._senderName = this.replaceSelfUserName(param1.sender_uname);
         }
         else
         {
            this._senderName = param1.sender_uname;
         }
         this._sex = RolesManager.instance.getRoleSexByID(param1.sender_utid);
         this._channel = getChannelNameByID(param1.channel);
         this._receiver = param1.target;
         this._sendTime = new Date(param1.send_time);
         this._recieveSex = RolesManager.instance.getRoleSexByID(param1.receive_utid);
         this._sender_utype = param1.sender_utype;
         this._showFace = param1.showFace;
         if(!this._showFace)
         {
            this._messageText = this._messageText.replace(/#1[0-9][0-9]/g,"");
         }
         if(param1.hasOwnProperty("sender_server_name"))
         {
            this._senderServerName = param1.sender_server_name;
         }
      }
      
      public static function getItemColorName(param1:int) : String
      {
         var _loc2_:IBasicInterface = ItemManager.getInstance().getItemTemplate(param1.toString());
         var _loc3_:String = parseColor(ItemQualityInfo.getQualityColor(_loc2_.quality));
         return "<font color=\'" + _loc3_ + "\'>[" + _loc2_.name + "]</font>";
      }
      
      private static function getItemNameAndNum(param1:Object) : String
      {
         var _loc2_:IBasicInterface = ItemManager.getInstance().getItemTemplate(param1.item_template_id.toString());
         var _loc3_:String = parseColor(ItemQualityInfo.getQualityColor(_loc2_.quality));
         var _loc4_:int = int(param1.item_num);
         return "<font color=\'" + _loc3_ + "\'>[" + _loc2_.name + "*" + _loc4_ + "]</font>";
      }
      
      public static function addColorId(param1:String, param2:String) : String
      {
         return "<font color=\'" + param2 + "\'>" + param1 + "</font>";
      }
      
      public static function parseColor(param1:uint) : String
      {
         return "#" + param1.toString(16);
      }
      
      private function replaceSelfUserName(param1:String) : String
      {
         if(param1)
         {
            param1 = NameTools.filterName(param1);
         }
         return param1;
      }
      
      public function getMessageContent(param1:Object) : String
      {
         var _loc2_:Object = param1.message_text;
         var _loc3_:String = XmlManager.temp_msg_content[_loc2_["template_id"]].@temp_content;
         var _loc4_:Array = this.parseMsgTemplateData(_loc2_["template_data"]);
         var _loc5_:int = 0;
         while(_loc5_ < _loc4_.length)
         {
            while(_loc3_.indexOf("{" + _loc5_ + "}") != -1)
            {
               _loc3_ = _loc3_.replace("{" + _loc5_ + "}",_loc4_[_loc5_]);
            }
            _loc3_ = _loc3_.replace(/\/r/g,"\n");
            _loc5_++;
         }
         return _loc3_;
      }
      
      private function parseMsgTemplateData(param1:Object) : Array
      {
         var key:* = undefined;
         var tid:int = 0;
         var bossID:int = 0;
         var randomBoss:XML = null;
         var str:String = null;
         var len:int = 0;
         var i:int = 0;
         var bossType:int = 0;
         var sId:int = 0;
         var endStr:String = null;
         var curName:String = null;
         var data:Object = param1;
         var value:Array = [];
         for(key in data)
         {
            if(data[key].hasOwnProperty("users"))
            {
               value.push(this.parseUsers(data[key]));
            }
            else if(data[key].hasOwnProperty("uname"))
            {
               value.push(this.parseUserInfo(data[key]));
            }
            else if(data[key].hasOwnProperty("item_template_id"))
            {
               if(data[key].item_id == 0)
               {
                  value.push(this.parseItemTempInfo(data[key]));
               }
               else
               {
                  value.push(this.parseItemInfo(data[key]));
               }
            }
            else if(data[key].hasOwnProperty("task_id"))
            {
               value.push(this.addFontColor(XmlManager.taskConf[data[key].task_id].@taskName,parseColor(ColorLib.darkOrange)));
            }
            else if(data[key].hasOwnProperty("achievement_id"))
            {
               value.push(this.addFontColor(AchievementManager.getAchievement(data[key].achievement_id).name,parseColor(ColorLib.darkOrange)));
            }
            else if(data[key].hasOwnProperty("title_id"))
            {
               value.push(this.addFontColor(XmlManager.titleXML.children().(@titleID == data[key].title_id).@titleName,parseColor(ColorLib.darkOrange)));
            }
            else if(data[key].hasOwnProperty("copy_id"))
            {
               value.push(this.addFontColor(CopyManager.getCopy(data[key].copy_id).name,parseColor(ColorLib.darkOrange)));
            }
            else if(data[key].hasOwnProperty("htid"))
            {
               tid = int(data[key].htid);
               value.push("<a href=\'event:" + TextLayoutManager.LINK_BASEHERO + "_" + tid + "\'>" + this.addFontColor(HeroDataUtil.indexHeroNameBytid(tid),parseColor(ColorLib.darkOrange)) + "</a>");
            }
            else if(data[key].hasOwnProperty("boss_id"))
            {
               bossID = int(data[key].boss_id);
               value.push(this.addFontColor(BossInfo.getBossXml(bossID).@name,parseColor(ColorLib.darkOrange)));
            }
            else if(data[key].hasOwnProperty("random_boss_id"))
            {
               bossID = int(data[key].random_boss_id);
               randomBoss = XmlManager.randombossteam.children().(@monstersquadID == bossID)[0];
               value.push(this.addFontColor(randomBoss.@name,parseColor(ColorLib.darkOrange)));
            }
            else if(data[key].hasOwnProperty("map_id"))
            {
               value.push(this.addFontColor(TreasureManager.getTreasure(data[key].map_id).name,parseColor(ColorLib.darkOrange)));
            }
            else if(data[key].hasOwnProperty("guild_name"))
            {
               value.push(this.addFontColor(data[key].guild_name,parseColor(ColorLib.darkOrange)));
            }
            else if(data[key].hasOwnProperty("world_resource_id"))
            {
               value.push(this.addFontColor(WorldResManager.getWorldRes(data[key].world_resource_id).name,parseColor(ColorLib.darkOrange)));
            }
            else if(data[key].hasOwnProperty("world_resource_ids"))
            {
               str = "";
               len = int(data[key].world_resource_ids.length);
               i = 0;
               while(i < len)
               {
                  str += XmlManager.seaPortConf[data[key].world_resource_ids[i]].@portName + "，";
                  i++;
               }
               if(str.charAt(str.length - 1) == "，")
               {
                  str = str.substring(0,str.length - 1);
               }
               value.push(this.addFontColor(str,parseColor(ColorLib.darkOrange)));
            }
            else if(data[key].hasOwnProperty("boss_reward"))
            {
               value.push(this.parseBossReward(data[key].boss_reward));
            }
            else if(data[key].hasOwnProperty("brid"))
            {
               value.push(this.parseBattleArea(data[key].brid));
            }
            else if(data[key].hasOwnProperty("vip"))
            {
               value.push(StringUtil.substitute("<font color=\'#ffe400\'>{0}</font>",data[key].vip));
               if(this._channel != ChannelLib.SYSTEM_BROADCAST)
               {
                  value.push(StringUtil.substitute("<a href=\'event:{0}_{1}\'>{2}</a>",TextLayoutManager.LINK_NOTIFICATION,NoticeConst.ONLINE_GIVE_GOLD,Globalization.getString("vipSalary.4")));
               }
            }
            else if(data[key].hasOwnProperty("charity"))
            {
               value.push(StringUtil.substitute("<a href=\'event:{0}_{1}\'>{2}</a>",TextLayoutManager.LINK_MODULE,ModuleName.MODULE_CHARRITY,Globalization.getString("vipSalary.5")));
            }
            else if(data[key].hasOwnProperty("cardId"))
            {
               value.push(this.addFontColor(String(XmlManager.card_setXML.children().(@id == data[key].cardId).@name),"#00ff00"));
            }
            else if(data[key].hasOwnProperty("town_id"))
            {
               value.push(this.addFontColor(String(XmlManager.townConf[data[key].town_id].@townName),"#FFC000"));
            }
            else if(data[key].hasOwnProperty("team_name"))
            {
               value.push(this.addFontColor(data[key].team_name,parseColor(ColorLib.darkOrange)));
            }
            else if(data[key].hasOwnProperty("worldboat_rank"))
            {
               value.push(addColorId(data[key].worldboat_rank,parseColor(ColorLib.darkOrange)));
            }
            else if(data[key].hasOwnProperty("guildboss_id"))
            {
               bossType = int(XmlManager.getXml("guildboss_team").children().(@monstersquadID == data[key].guildboss_id).@randomType);
               if(bossType == 1)
               {
                  value.push(this.addFontColor(String(XmlManager.getXml("guildboss_team").children().(@monstersquadID == data[key].guildboss_id).@name),"#fc00ff"));
               }
               else
               {
                  value.push(this.addFontColor(String(XmlManager.getXml("guildboss_team").children().(@monstersquadID == data[key].guildboss_id).@name),"#bb0000"));
               }
            }
            else if(data[key].hasOwnProperty("guildboss_item"))
            {
               value.push(this.parseUnionBoss(data[key].guildboss_item));
            }
            else if(data[key].hasOwnProperty("compositeA"))
            {
               value.push(this.parseMingGe(data[key],1));
            }
            else if(data[key].hasOwnProperty("compositeB"))
            {
               value.push(this.parseMingGe(data[key],2));
            }
            else if(data[key].hasOwnProperty("gold"))
            {
               value.push(addColorId(data[key].gold + Globalization.jinbi,parseColor(ColorLib.darkOrange)));
            }
            else if(data[key].hasOwnProperty("salesroom"))
            {
               sId = int(data[key].mingzi.indexOf(".s"));
               if(sId == -1)
               {
                  endStr = data[key].mingzi + "." + data[key].servername;
               }
               else
               {
                  curName = data[key].mingzi.slice(0,sId);
                  endStr = curName + "." + data[key].servername;
               }
               value.push(this.addFontColor(endStr,parseColor(ColorLib.yellow)));
            }
            else if(data[key].hasOwnProperty("belly"))
            {
               value.push(this.addFontColor(data[key].belly + Globalization.beili,parseColor(ColorLib.darkOrange)));
            }
            else if(data[key].hasOwnProperty("elveTid"))
            {
               value.push(this.parseSpiritName(data[key]));
            }
            else if(data[key].hasOwnProperty("redpaper"))
            {
               value.push(addColorId(StringUtil.substitute("<a href=\'event:{0}_{1}_{2}_{3}_{4}\'>{5}</a>",TextLayoutManager.LINK_MODULE_REDPAPER_WITHPARAMETERS,ModuleName.REDPAPER_SEND_MODULE,data[key].bonus_id,data[key].bonus_location,data[key].bonus_type,Globalization.getString("redchat.1")),"#FF0000"));
            }
            else if(data[key].hasOwnProperty("ghost_ship_port_ids"))
            {
               str = "";
               len = int(data[key].ghost_ship_port_ids.length);
               i = 0;
               while(i < len)
               {
                  str += XmlManager.seaPortConf[data[key].ghost_ship_port_ids[i]].@portName + "，";
                  i++;
               }
               if(str.charAt(str.length - 1) == "，")
               {
                  str = str.substring(0,str.length - 1);
               }
               value.push(this.addFontColor(str,parseColor(ColorLib.darkOrange)));
            }
            else
            {
               value.push(data[key]);
            }
         }
         return value;
      }
      
      private function parseSpiritName(param1:Object) : String
      {
         var curTid:int = 0;
         var spiritName:String = null;
         var spiritQuality:int = 0;
         var colorStr:String = null;
         var value:String = null;
         var data:Object = param1;
         curTid = int(data.elveTid);
         spiritName = XmlManager.geniusXml.children().(@id == curTid).attribute("name");
         spiritQuality = int(XmlManager.geniusXml.children().(@id == curTid).attribute("quality"));
         colorStr = parseColor(ItemQualityInfo.getQualityColor(spiritQuality));
         value = addColorId(spiritName,colorStr);
         return value;
      }
      
      private function parseUnderGroundAuction(param1:Object) : String
      {
         return "";
      }
      
      private function parseMingGe(param1:Object, param2:int) : String
      {
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc3_:String = "";
         if(param2 == 1)
         {
            for(_loc4_ in param1)
            {
               if(_loc4_ != "compositeA")
               {
                  if(param1[_loc4_])
                  {
                     _loc3_ += getItemNameAndNum(param1[_loc4_]) + "、";
                  }
               }
            }
            if(_loc3_.charAt(_loc3_.length - 1) == "、" || _loc3_.charAt(_loc3_.length - 1) == "，")
            {
               _loc3_ = _loc3_.substring(0,_loc3_.length - 1);
            }
         }
         else
         {
            for(_loc5_ in param1)
            {
               if(_loc5_ != "compositeB")
               {
                  if(param1[_loc5_])
                  {
                     if(param1[_loc5_].item_id != 0)
                     {
                        _loc3_ += this.parseItemInfo(param1[_loc5_]) + "、";
                     }
                  }
               }
            }
            if(_loc3_.charAt(_loc3_.length - 1) == "、" || _loc3_.charAt(_loc3_.length - 1) == "，")
            {
               _loc3_ = _loc3_.substring(0,_loc3_.length - 1);
            }
         }
         return _loc3_;
      }
      
      private function parseUnionBoss(param1:Object) : String
      {
         var _loc3_:* = undefined;
         var _loc2_:String = "";
         for(_loc3_ in param1)
         {
            if(param1[_loc3_].item_id == 0)
            {
               _loc2_ += this.parseItemTempInfo(param1[_loc3_]) + "、";
            }
            else
            {
               _loc2_ += this.parseItemInfo(param1[_loc3_]) + "、";
            }
         }
         if(_loc2_.charAt(_loc2_.length - 1) == "、" || _loc2_.charAt(_loc2_.length - 1) == "，")
         {
            _loc2_ = _loc2_.substring(0,_loc2_.length - 1);
         }
         return _loc2_;
      }
      
      private function parseBattleArea(param1:String) : String
      {
         return StringUtil.substitute("<font color=\'#ff0000\'><a href=\'event:{0}_{1}\'>[{2}]</a></font>",TextLayoutManager.LINK_BATTLE,param1,Globalization.mailzhanbaolianjie);
      }
      
      private function parseBossReward(param1:Object) : String
      {
         var _loc3_:* = undefined;
         var _loc2_:String = "";
         _loc2_ += param1.belly ? param1.belly + Globalization.beili + "、" : "";
         _loc2_ += param1.prestige ? param1.prestige + Globalization.shengwang + "、" : "";
         _loc2_ += param1.experience ? param1.experience + Globalization.yueli + "、" : "";
         _loc2_ += param1.gold ? param1.gold + Globalization.jinbi + "、" : "";
         _loc2_ += param1.energy ? param1.energy + Globalization.getString("split.25") + "、" : "";
         _loc2_ += param1.element ? param1.element + Globalization.getString("split.24") + "、" : "";
         _loc2_ += param1.star ? param1.star + Globalization.getString("Astrolabe.button.stoneName") + "、" : "";
         for(_loc3_ in param1.items)
         {
            if(param1.items[_loc3_].item_id == 0)
            {
               _loc2_ += this.parseItemTempInfo(param1.items[_loc3_]) + "、";
            }
            else
            {
               _loc2_ += this.parseItemInfo(param1.items[_loc3_]) + "、";
            }
         }
         if(_loc2_.charAt(_loc2_.length - 1) == "、" || _loc2_.charAt(_loc2_.length - 1) == "，")
         {
            _loc2_ = _loc2_.substring(0,_loc2_.length - 1);
         }
         return _loc2_;
      }
      
      private function parseItemTempInfo(param1:Object) : String
      {
         var _loc2_:String = "";
         var _loc3_:String = getItemColorName(param1.item_template_id);
         if(this._channel == ChannelLib.SYSTEM_BROADCAST)
         {
            _loc2_ = _loc3_;
         }
         else
         {
            _loc2_ = StringUtil.substitute("<a href=\'event:{0}_{1}_{2}\'>{3}</a>",TextLayoutManager.LINK_ITEM,param1.item_id,param1.item_template_id,_loc3_);
         }
         return _loc2_ + (" * " + param1.item_num ? StringUtil.substitute(Globalization.getString("bag.51"),param1.item_num) : "");
      }
      
      private function parseItemInfo(param1:Object) : String
      {
         var _loc2_:String = "";
         var _loc3_:String = getItemColorName(param1.item_template_id);
         var _loc4_:ByteArray = new ByteArray();
         _loc4_.writeObject(param1);
         _loc4_.position = 0;
         var _loc5_:String = "";
         var _loc6_:Number = _loc4_.length;
         var _loc7_:int = 0;
         while(_loc7_ < _loc6_)
         {
            _loc5_ += this.bin2hex(_loc4_[_loc7_]);
            _loc7_++;
         }
         if(this._channel == ChannelLib.SYSTEM_BROADCAST)
         {
            _loc2_ = _loc3_;
         }
         else
         {
            _loc2_ = StringUtil.substitute("<a href=\'event:{0}_{1}\'>{2}</a>",TextLayoutManager.LINK_ITEMINFO,_loc5_,_loc3_);
         }
         return _loc2_ + (" * " + param1.item_num ? StringUtil.substitute(Globalization.getString("bag.51"),param1.item_num) : "");
      }
      
      private function bin2hex(param1:int) : String
      {
         if(param1 < 16)
         {
            return "0" + param1.toString(16);
         }
         return param1.toString(16);
      }
      
      private function parseUserInfo(param1:Object) : String
      {
         var _loc2_:String = "";
         var _loc3_:Boolean = RolesManager.instance.getSexIsMan(param1.utid);
         var _loc4_:String = parseColor(ColorLib.color_EB1167);
         if(_loc3_)
         {
            _loc4_ = parseColor(ColorLib.color_15ABE1);
         }
         UserBaseInfoGroup.instance.addUserBaseInfo(param1.uid,param1.uname);
         if(MainData.getInstance().userData.uid == param1.uid)
         {
            param1.uname = this.replaceSelfUserName(param1.uname);
         }
         var _loc5_:String = "<font color=\'" + _loc4_ + "\'>[" + param1.uname + "]</font>";
         if(this._channel == ChannelLib.SYSTEM_BROADCAST)
         {
            _loc2_ = _loc5_;
         }
         else
         {
            _loc2_ = StringUtil.substitute("<a href=\'event:{0}_{1}_{2}\'>{3}</a>",TextLayoutManager.LINK_USER,param1.uid,int(param1.serverid),_loc5_);
         }
         return _loc2_;
      }
      
      private function parseUsers(param1:Object) : String
      {
         var _loc3_:String = null;
         var _loc2_:String = "";
         for(_loc3_ in param1.users)
         {
            _loc2_ += this.parseUserInfo(param1.users[_loc3_]) + "、";
         }
         if(_loc2_.charAt(_loc2_.length - 1) == "、")
         {
            _loc2_ = _loc2_.substring(0,_loc2_.length - 1);
         }
         return _loc2_;
      }
      
      private function addFontColor(param1:String, param2:String) : String
      {
         return "<font color=\'" + param2 + "\'>[" + param1 + "]</font>";
      }
      
      public function get senderServerName() : String
      {
         return this._senderServerName;
      }
      
      public function get achievement() : String
      {
         return this._achievement;
      }
      
      public function get messageText() : String
      {
         return this._messageText;
      }
      
      public function get senderID() : uint
      {
         return this._senderID;
      }
      
      public function get senderName() : String
      {
         return this._senderName;
      }
      
      public function get sendTime() : Date
      {
         return this._sendTime;
      }
      
      public function get channel() : String
      {
         return this._channel;
      }
      
      public function get sex() : String
      {
         return this._sex;
      }
      
      public function get receiver() : String
      {
         return this._receiver;
      }
      
      public function get recieveSex() : String
      {
         return this._recieveSex;
      }
      
      public function get sender_utype() : int
      {
         return this._sender_utype;
      }
      
      public function get showFace() : int
      {
         return this._showFace;
      }
   }
}

