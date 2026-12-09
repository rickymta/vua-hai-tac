package game.modules.newworldmine.mvc.model
{
   import flash.utils.Dictionary;
   import game.Environment;
   import game.data.MainData;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import game.modules.newworldmine.mvc.model.vo.DataVO;
   import game.modules.newworldmine.mvc.model.vo.MineVO;
   import game.modules.newworldmine.mvc.model.vo.ReportVO;
   import game.modules.newworldmine.mvc.view.components.NewWorldMineComp;
   import game.modules.newworldmine.mvc.view.components.ReportComp;
   import game.modules.newworldmine.mvc.view.utils.GL;
   import game.modules.vassal.proxy.ConquerVassalProxy;
   import game.mvc.NoticeConst;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.TextStyle;
   import util.time.TimeManager;
   
   public class DataProxy extends Proxy implements IProxy
   {
      
      public static const NAME:String = "game.modules.newworldmine.model.DataProxy";
      
      private var _dataVO:DataVO = new DataVO();
      
      public function DataProxy()
      {
         this._dataVO.myMineOccupationCD = new Vector.<Number>(2,true);
         this._dataVO.myMineProtectionCD = new Vector.<Number>(2,true);
         this._dataVO.protectionCD = new Vector.<Number>(2,true);
         this._dataVO.myPlunderFailCD = new Vector.<Number>(2,true);
         this._dataVO.nextNPCAttackCD = new Vector.<Number>(2,true);
         this._dataVO.occupationTipCD = new Vector.<Number>(2,true);
         this._dataVO.occupationCD = new Vector.<Number>(2,true);
         this._dataVO.npcAttackNowCD = new Vector.<Number>(2,true);
         this._dataVO.nowInPageNum = 1;
         this._dataVO.initDataSourceNeedNum = 3;
         super(NAME,this._dataVO);
      }
      
      private function _updateInitDataSourceReadyNum() : void
      {
         ++this._dataVO.initDataSourceReadyNum;
         if(this._dataVO.initDataSourceNeedNum == this._dataVO.initDataSourceReadyNum)
         {
            sendNotification(NoticeConst.NEW_WORLD_MINE_DATA_READY);
         }
      }
      
      public function dataCommonReady() : void
      {
         this._config();
         this._updateInitDataSourceReadyNum();
      }
      
      private function _config() : void
      {
         var _loc1_:XML = XmlManager.npc_res.npc_res[0];
         var _loc2_:Array = String(_loc1_.@fightCost).split(TextStyle.CHAR_COMMA);
         if(_loc2_[0])
         {
            this._dataVO.npcAttackNowSpendType = 0;
            this._dataVO.npcAttackNowSpend = _loc2_[0];
         }
         else if(_loc2_[1])
         {
            this._dataVO.npcAttackNowSpendType = 1;
            this._dataVO.npcAttackNowSpend = _loc2_[1];
         }
         else
         {
            this._dataVO.npcAttackNowSpendType = 2;
         }
         this._dataVO.pageNum = int(_loc1_.@pageNum);
         this._dataVO.pageName = String(_loc1_.@pageName);
         this._dataVO.mineNum = int(_loc1_.@mineNum);
         this._dataVO.startTime = this._hoursMinSecToUTC(String(_loc1_.@startTime));
         this._dataVO.endTime = this._hoursMinSecToUTC(String(_loc1_.@endTime));
         this._minesConfig(String(_loc1_.@mines).split(TextStyle.CHAR_COMMA));
         this._npcConfig();
      }
      
      private function _hoursMinSecToUTC(param1:String) : Number
      {
         var _loc2_:Number = Number(param1.substring(0,2));
         var _loc3_:Number = Number(param1.substring(2,4));
         var _loc4_:Number = Number(param1.substring(4,6));
         var _loc5_:Date = new Date();
         _loc5_.setTime(TimeManager.getInstance().getTime());
         _loc5_.setHours(_loc2_,_loc3_,_loc4_);
         return _loc5_.time;
      }
      
      private function _minesConfig(param1:Array) : void
      {
         var _loc2_:Array = null;
         this._dataVO.minesConfig = new Dictionary();
         var _loc3_:* = int(param1.length - 1);
         while(_loc3_ > -1)
         {
            _loc2_ = String(param1[_loc3_]).split(TextStyle.CHAR_VERTICAL_BARS);
            this._dataVO.minesConfig[TextStyle.CHAR_UNDERLINE + String(_loc2_[0])] = [_loc2_[1],_loc2_[2],_loc2_[3],_loc2_[4]];
            _loc3_--;
         }
      }
      
      private function _npcConfig() : void
      {
         var _loc2_:XML = null;
         this._dataVO.npcConfig = new Dictionary();
         var _loc1_:XMLList = XmlManager.npc_pirate.npc_pirate;
         var _loc3_:* = int(_loc1_.length() - 1);
         while(_loc3_ > -1)
         {
            _loc2_ = _loc1_[_loc3_];
            this._dataVO.npcConfig[TextStyle.CHAR_UNDERLINE + String(_loc2_.@npcID)] = [String(_loc2_.@npcName),int(_loc2_.@npcIcon)];
            _loc3_--;
         }
      }
      
      public function minesInfo(param1:Array, param2:Boolean = false) : void
      {
         var _loc3_:* = int(param1.length - 1);
         while(_loc3_ > -1)
         {
            this.mineInfo(param1[_loc3_]);
            _loc3_--;
         }
         if(param2)
         {
            this._updateInitDataSourceReadyNum();
         }
      }
      
      public function mineInfo(param1:Object) : int
      {
         var _loc4_:Array = null;
         var _loc2_:MineVO = new MineVO();
         _loc2_.id = param1.resource_id;
         var _loc3_:Array = this._dataVO.minesConfig[TextStyle.CHAR_UNDERLINE + _loc2_.id];
         _loc2_.inPageNum = _loc3_[0];
         _loc2_.icon = _loc3_[1];
         _loc2_.name = _loc3_[2];
         _loc2_.output = _loc3_[3];
         _loc2_.occupantIsSelf = Boolean(param1.uid == MainData.getInstance().userData.uid);
         if(param1.uid == 1)
         {
            _loc2_.isNPC = true;
            _loc2_.occupantID = param1.pirate_id;
            _loc4_ = this._dataVO.npcConfig[TextStyle.CHAR_UNDERLINE + _loc2_.occupantID];
            _loc2_.occupantName = _loc4_[0];
            _loc2_.occupantInfo = "Lv." + param1.serverarmylevel + " " + _loc4_[0];
            _loc2_.occupantFlag = _loc4_[1];
         }
         else
         {
            _loc2_.isNPC = false;
            _loc2_.occupantID = param1.uid;
            _loc2_.occupantName = param1.uname;
            _loc2_.occupantInfo = "Lv." + param1.level + " " + param1.uname;
            _loc2_.occupantFlag = param1.group_id;
            _loc2_.occupantGuildID = param1.guild_id;
            _loc2_.occupantGuildIcon = UrlManager.getEmblemSmallUrl(param1.guild_emblem);
            _loc2_.occupantGuildName = TextStyle.LINK_NAME_U.replace(TextStyle.R_DATA,NewWorldMineComp.EVENT_VIEW_GUILD).replace(TextStyle.R_COLOR,"fff5ce").replace(TextStyle.R_NAME,param1.guild_name);
            if(!_loc2_.occupantIsSelf)
            {
               _loc2_.occupantName = TextStyle.LINK_NAME_U.replace(TextStyle.R_DATA,NewWorldMineComp.EVENT_VIEW_USER_INFO).replace(TextStyle.R_COLOR,"fff5ce").replace(TextStyle.R_NAME,_loc2_.occupantName);
            }
         }
         _loc2_.occupationEndTime = param1.due_time * 1000;
         _loc2_.protectionEndTime = param1.protect_time * 1000;
         var _loc5_:int = this.pageIndex(_loc2_.id);
         this._dataVO.pageMines[_loc5_] = _loc2_;
         return _loc5_;
      }
      
      public function pageIndex(param1:int) : int
      {
         var _loc2_:int = param1 % this._dataVO.pageMineNumMax - 1;
         if(_loc2_ == -1)
         {
            _loc2_ = this._dataVO.pageMineNumMax - 1;
         }
         return _loc2_;
      }
      
      public function initData(param1:Object) : void
      {
         var _loc2_:Object = param1.selfinfo;
         this._dataVO.myOccupationTimesRemaining = _loc2_.occupy_count;
         this._dataVO.myPlunderTimesRemaining = _loc2_.plunder_count;
         this._dataVO.portID = _loc2_.port_id;
         this.batchReport(_loc2_.va_battle_info);
         this.setMyPlunderFailCD(_loc2_.plunder_cool_time * 1000);
         if(Boolean(param1.resinfo) && Boolean((param1.resinfo as Array).length))
         {
            this.myMine(param1.resinfo[0]);
            this.setNpcAttackNowCD(_loc2_.manual_cd * 1000);
         }
         this._updateInitDataSourceReadyNum();
      }
      
      public function batchReport(param1:Array) : void
      {
         var _loc2_:int = int(param1.length);
         this._dataVO.reports = new Vector.<ReportVO>();
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            this._dataVO.reports[_loc3_] = this.report(param1[_loc3_],true);
            _loc3_++;
         }
      }
      
      public function report(param1:Object, param2:Boolean = false) : ReportVO
      {
         var _loc3_:String = null;
         var _loc5_:String = null;
         var _loc6_:String = null;
         var _loc7_:String = null;
         var _loc4_:ReportVO = new ReportVO();
         for(_loc3_ in param1)
         {
            _loc4_[_loc3_] = param1[_loc3_];
         }
         _loc4_.attackerID = _loc4_.attacker.id;
         _loc4_.attackerName = _loc4_.attacker.name;
         _loc4_.defenderID = _loc4_.defender.id;
         _loc4_.defenderName = _loc4_.defender.name;
         _loc5_ = "<font color=\'#00FF00\'>" + this._hoursMinSec(_loc4_.time * 1000) + "</font>";
         _loc6_ = this._reportTemplateName(_loc4_.attackerID,_loc4_.attackerName,_loc4_.pirate_id);
         _loc7_ = this._reportTemplateName(_loc4_.defenderID,_loc4_.defenderName,_loc4_.pirate_id);
         if(_loc4_.defenderID == MainData.getInstance().userData.uid && !param2)
         {
            if(_loc4_.result)
            {
               this.resetMyMine();
            }
            sendNotification(NoticeConst.NEW_WORLD_MINE_DEFENCE_RESULT,_loc4_);
         }
         var _loc8_:String = "";
         if(_loc4_.type == 5)
         {
            if(_loc4_.npc_count)
            {
               _loc4_.content = StringUtil.substitute(GL.REPORT_REWARD,_loc7_,_loc4_.npc_count,_loc4_.belly);
            }
            else
            {
               _loc4_.content = StringUtil.substitute(GL.REPORT_REWARD_0,_loc7_,_loc4_.belly);
            }
         }
         else if(_loc4_.type == 4)
         {
            if(_loc4_.result)
            {
               _loc8_ = StringUtil.substitute(GL.REPORT_PLUNDER_WIN,_loc5_,_loc6_,_loc7_);
            }
            else
            {
               _loc8_ = StringUtil.substitute(GL.REPORT_PLUNDER_LOSE,_loc5_,_loc6_,_loc7_);
            }
         }
         else if(_loc4_.result)
         {
            _loc8_ = StringUtil.substitute(GL.REPORT_OCCUPATION_WIN,_loc5_,_loc6_,_loc7_);
         }
         else
         {
            _loc8_ = StringUtil.substitute(GL.REPORT_OCCUPATION_LOSE,_loc5_,_loc6_,_loc7_);
         }
         var _loc9_:String = TextStyle.LINK_NAME.replace(TextStyle.R_DATA,ReportComp.EVENT_VIEW_PLAYBACK + TextStyle.CHAR_UNDERLINE + _loc4_.brid).replace(TextStyle.R_COLOR,"00FF00").replace(TextStyle.R_NAME," " + GL.PLAYBACK);
         if(_loc4_.type != 5)
         {
            _loc4_.content = _loc8_ + _loc9_;
         }
         return _loc4_;
      }
      
      private function _reportTemplateName(param1:int, param2:String, param3:int) : String
      {
         var _loc4_:String = "";
         if(param1 == 1)
         {
            _loc4_ = "<font color=\'#FF0000\'>" + this._dataVO.npcConfig[TextStyle.CHAR_UNDERLINE + param3][0] + "</font>";
         }
         else if(param1 == MainData.getInstance().userData.uid)
         {
            _loc4_ = "<font color=\'#FF0000\'>" + GL.YOU + "</font>";
         }
         else
         {
            _loc4_ = TextStyle.LINK_NAME_U.replace(TextStyle.R_DATA,ReportComp.EVENT_VIEW_PLAYBACK_USER_INFO + TextStyle.CHAR_UNDERLINE + param1 + TextStyle.CHAR_UNDERLINE + param2).replace(TextStyle.R_COLOR,"FFFFFF").replace(TextStyle.R_NAME,param2);
         }
         return _loc4_;
      }
      
      private function _hoursMinSec(param1:Number) : String
      {
         var _loc2_:Date = new Date();
         _loc2_.setTime(param1);
         var _loc3_:Number = _loc2_.hours;
         var _loc4_:Number = _loc2_.minutes;
         var _loc5_:Number = _loc2_.seconds;
         var _loc6_:String = _loc3_ > 9 ? String(_loc3_) + " : " : "0" + _loc3_ + " : ";
         var _loc7_:String = _loc4_ > 9 ? String(_loc4_) + " : " : "0" + _loc4_ + " : ";
         var _loc8_:String = _loc5_ > 9 ? String(_loc5_) : "0" + _loc5_;
         return _loc6_ + _loc7_ + _loc8_;
      }
      
      public function myMine(param1:Object) : void
      {
         var _loc2_:Array = null;
         this.resetMyMine();
         if(param1.resource_id)
         {
            this._dataVO.myMineID = param1.resource_id;
            this._dataVO.myMineInPageNum = param1.page_id;
            _loc2_ = this._dataVO.minesConfig[TextStyle.CHAR_UNDERLINE + this._dataVO.myMineID];
            this._dataVO.myMineIcon = "bitmaps/world/" + _loc2_[1] + ".png";
            this._dataVO.myMineOutput = _loc2_[3];
            this.setMyMineOccupationCD(param1.due_time * 1000);
            this.setMyProtectionCD(param1.protect_time * 1000);
            sendNotification(NoticeConst.NEW_WORLD_MINE_MY,[this._dataVO.myMineIcon,this._dataVO.myMineOutput]);
         }
         if(Boolean(param1.nextnpctime) && Boolean(param1.pirate_id))
         {
            this.setNPCAttack(param1.nextnpctime * 1000,param1.pirate_id,param1.npc_count++);
         }
      }
      
      public function setMyMineOccupationCD(param1:Number) : void
      {
         if(TimeManager.getInstance().getTime() < param1)
         {
            this._dataVO.myMineOccupationCD[0] = TimeManager.getInstance().getTime();
            this._dataVO.myMineOccupationCD[1] = param1;
         }
      }
      
      public function setMyProtectionCD(param1:Number) : void
      {
         if(TimeManager.getInstance().getTime() < param1)
         {
            this._dataVO.myMineProtectionCD[0] = TimeManager.getInstance().getTime();
            this._dataVO.myMineProtectionCD[1] = param1;
         }
      }
      
      public function setProtectionCD(param1:Number) : void
      {
         if(TimeManager.getInstance().getTime() < param1)
         {
            this._dataVO.protectionCD[0] = TimeManager.getInstance().getTime();
            this._dataVO.protectionCD[1] = param1;
         }
      }
      
      public function setMyPlunderFailCD(param1:Number) : void
      {
         if(TimeManager.getInstance().getTime() < param1)
         {
            this._dataVO.myPlunderFailCD[0] = TimeManager.getInstance().getTime();
            this._dataVO.myPlunderFailCD[1] = param1;
         }
      }
      
      public function setNPCAttack(param1:Number, param2:int, param3:int) : void
      {
         var _loc4_:String = null;
         var _loc5_:String = null;
         if(TimeManager.getInstance().getTime() < param1)
         {
            this._dataVO.nextNPCAttackCD[0] = TimeManager.getInstance().getTime();
            this._dataVO.nextNPCAttackCD[1] = param1;
            _loc4_ = StringUtil.substitute(GL.NEXT_ATTACK_NPC_CD,param3);
            _loc5_ = StringUtil.substitute(GL.NEXT_ATTACK_NPC_NAME,param3);
            sendNotification(NoticeConst.NEW_WORLD_MINE_NPC_ATTACK,[_loc4_,_loc5_,this._dataVO.npcConfig[TextStyle.CHAR_UNDERLINE + param2][0]]);
         }
      }
      
      public function setOccupationTipCD(param1:Number) : void
      {
         if(TimeManager.getInstance().getTime() < param1)
         {
            this._dataVO.occupationTipCD[0] = TimeManager.getInstance().getTime();
            this._dataVO.occupationTipCD[1] = param1;
         }
      }
      
      public function setOccupationCD(param1:Number) : void
      {
         if(TimeManager.getInstance().getTime() < param1)
         {
            this._dataVO.occupationCD[0] = TimeManager.getInstance().getTime();
            this._dataVO.occupationCD[1] = param1;
         }
      }
      
      public function setNpcAttackNowCD(param1:Number) : void
      {
         if(TimeManager.getInstance().getTime() < param1)
         {
            this._dataVO.npcAttackNowCD[0] = TimeManager.getInstance().getTime();
            this._dataVO.npcAttackNowCD[1] = param1;
         }
      }
      
      public function resetMyMine() : void
      {
         this._dataVO.myMineIcon = null;
         this._dataVO.myMineOutput = null;
         this._dataVO.myMineOccupationCD[1] = 0;
         this._dataVO.myMineProtectionCD[1] = 0;
      }
      
      public function attackMine(param1:int) : MineVO
      {
         var _loc2_:MineVO = this._dataVO.pageMines[param1];
         this._dataVO.nowViewMineInPageNum = this._dataVO.nowInPageNum;
         this._dataVO.nowViewMineID = _loc2_.id;
         this._dataVO.nowViewMineUID = _loc2_.occupantID;
         this._dataVO.nowViewMineUName = _loc2_.occupantName;
         this._dataVO.nowViewMineGuildID = _loc2_.occupantGuildID;
         this._dataVO.nowViewMineProtectionEndTime = _loc2_.protectionEndTime;
         return _loc2_;
      }
      
      public function mineTip(param1:int) : String
      {
         var _loc4_:String = null;
         var _loc5_:String = null;
         var _loc2_:MineVO = this._dataVO.pageMines[param1];
         var _loc3_:String = "";
         var _loc6_:Number = TimeManager.getInstance().getTime();
         if(_loc6_ > this._dataVO.startTime && _loc6_ < this._dataVO.endTime)
         {
            _loc3_ = GL.OCCUPATION_CD + ":";
            if(_loc6_ < _loc2_.occupationEndTime)
            {
               this.setOccupationTipCD(_loc2_.occupationEndTime);
               _loc3_ += TextStyle.formatTime(TimeManager.getInstance().getTime(),this._dataVO.occupationTipCD[0],this._dataVO.occupationTipCD[1],true);
            }
            else
            {
               _loc3_ += GL.CAN_OCCUPATION;
            }
         }
         else
         {
            _loc4_ = this._hoursMinSec(this._dataVO.startTime);
            _loc5_ = this._hoursMinSec(this._dataVO.endTime);
            _loc3_ = StringUtil.substitute(GL.CAN_OCCUPATION_TIP,_loc4_,_loc5_) + TextStyle.CHAR_BREAK + StringUtil.substitute(GL.CAN_PLUNDER_TIP,_loc4_,_loc5_);
         }
         return _loc3_;
      }
      
      public function occupationCheck() : String
      {
         var _loc2_:String = null;
         var _loc1_:ConquerVassalProxy = ConquerVassalProxy(facade.retrieveProxy(ConquerVassalProxy.NAME));
         if(this._dataVO.myOccupationTimesRemaining < 1)
         {
            _loc2_ = GL.OCCUPATION_TIMES_REMAINING;
         }
         else if(TimeManager.getInstance().getTime() < MainData.getInstance().userData.fight_cdtime * 1000)
         {
            _loc2_ = GL.NOT_CAN_OCCUPATION_TIP_1;
         }
         else if(MainData.getInstance().userData.cur_execution < Environment.conquerNeedMovement && !MainData.getInstance().userData.resource_execution)
         {
            _loc2_ = GL.NOT_CAN_OCCUPATION_TIP_2;
         }
         else if(TimeManager.getInstance().getTime() < this._dataVO.nowViewMineProtectionEndTime)
         {
            _loc2_ = GL.NOT_CAN_OCCUPATION_TIP_3;
         }
         else if(!_loc1_.formationHeroHasEnoughBloodPackage())
         {
            _loc2_ = GL.NOT_CAN_OCCUPATION_TIP_4;
         }
         else if(!MainData.getInstance().ownFormationsData.curFormationHasHero())
         {
            _loc2_ = GL.NOT_CAN_OCCUPATION_TIP_5;
         }
         return _loc2_;
      }
      
      public function plunderCheck() : String
      {
         var _loc1_:String = null;
         if(this._dataVO.myPlunderTimesRemaining < 1)
         {
            _loc1_ = GL.PLUNDER_TIMES_REMAINING;
         }
         else if(TimeManager.getInstance().getTime() < this._dataVO.nowViewMineProtectionEndTime)
         {
            _loc1_ = GL.NOT_CAN_PLUNDER_TIP_1;
         }
         else if(TimeManager.getInstance().getTime() < this._dataVO.myPlunderFailCD[1])
         {
            _loc1_ = GL.NOT_CAN_PLUNDER_TIP_2;
         }
         return _loc1_;
      }
      
      public function get dataVO() : DataVO
      {
         return this._dataVO;
      }
   }
}

