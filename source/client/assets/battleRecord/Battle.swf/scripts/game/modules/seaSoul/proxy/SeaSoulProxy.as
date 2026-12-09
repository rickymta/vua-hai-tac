package game.modules.seaSoul.proxy
{
   import flash.utils.Dictionary;
   import game.data.MainData;
   import game.data.seaSoul.SeaSoulData;
   import game.data.skill.SkillAndBuffXMLManager;
   import game.data.skill.SkillInfoADT;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.modules.seaSoul.manager.PalaceBigInfo;
   import game.modules.seaSoul.manager.PalaceInfo;
   import game.modules.seaSoul.manager.SeaSoulManager;
   import game.modules.seaSoul.manager.StarfishInfo;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import game.xmlParsers.affix.AffixManager;
   import game.xmlParsers.affix.IAffix;
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class SeaSoulProxy extends Proxy
   {
      
      public static const NAME:String = "game.modules.seaSoul.proxy.SeaSoulProxy";
      
      private var _palaceUpgradeStatus:Boolean = false;
      
      public function SeaSoulProxy(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      public function get palaceUpgradeStatus() : Boolean
      {
         return this._palaceUpgradeStatus;
      }
      
      public function refineSeaSoul(param1:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_REFINE_SEASOUL,new SocketCallback(NetConst.RE_REFINE_SEASOUL,[param1]),param1);
      }
      
      private function refineSeaSoulBack(param1:SocketDataEvent) : void
      {
         var _loc3_:int = 0;
         var _loc4_:Object = null;
         var _loc5_:* = undefined;
         var _loc6_:game.items.framework.items.Item = null;
         var _loc2_:Object = param1.data;
         if(_loc2_.ret == 1)
         {
            MainData.getInstance().seaSoulData.seaSoulNum = MainData.getInstance().seaSoulData.seaSoulNum + int(_loc2_.addnum);
            _loc3_ = int(param1.callbackParames[0]);
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - SeaSoulManager.getRefineSeaSoulCost(_loc3_);
            _loc4_ = _loc2_.item;
            for(_loc5_ in _loc4_)
            {
               _loc6_ = ItemFactory.creatItem(_loc4_[_loc5_]);
               MainData.getInstance().bagData.setGridItem(_loc5_,_loc6_);
            }
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("seaSoul.9"),_loc2_.addnum),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            sendNotification(NoticeConst.SC_REFINE_SEASOUL);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("explore.39"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      public function openNextPalace() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_OPEN_NEXT_SOUL_PALACE,new SocketCallback(NetConst.RE_OPEN_NEXT_SOUL_PALACE));
      }
      
      private function openNextPalaceBack(param1:SocketDataEvent) : void
      {
         var _loc3_:Object = null;
         var _loc4_:* = undefined;
         var _loc5_:SeaSoulData = null;
         var _loc6_:int = 0;
         var _loc7_:PalaceBigInfo = null;
         var _loc8_:game.items.framework.items.Item = null;
         var _loc2_:Object = param1.data;
         if(param1.data.ret == 1)
         {
            _loc3_ = _loc2_.baginfo;
            for(_loc4_ in _loc3_)
            {
               _loc8_ = ItemFactory.creatItem(_loc3_[_loc4_]);
               MainData.getInstance().bagData.setGridItem(_loc4_,_loc8_);
            }
            _loc5_ = MainData.getInstance().seaSoulData;
            _loc5_.openBigPalaceIds = _loc2_.curPalaceBigs;
            _loc5_.openPalaceIds = _loc2_.finishedPalaces;
            _loc5_.openStarfishIds = _loc2_.finishedStarfishes;
            _loc5_.updateAllStarfish();
            sendNotification(NoticeConst.SC_OPEN_NEXT_SOUL_PALACE);
            _loc6_ = _loc5_.curBigPalaceId;
            _loc7_ = SeaSoulManager.getBigPalaceInfoById(_loc6_);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("seaSoul.23"),_loc7_.palaceName),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("seaSoul.2"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      public function lightenStar(param1:int, param2:Array, param3:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_LIGHTEN_SEASTAR,new SocketCallback(NetConst.RE_LIGHTEN_SEASTAR,[param1,param2,param3]),param1);
      }
      
      private function lightenStarBack(param1:SocketDataEvent) : void
      {
         var _loc3_:Array = null;
         var _loc4_:SeaSoulData = null;
         var _loc5_:Array = null;
         var _loc6_:Dictionary = null;
         var _loc7_:int = 0;
         var _loc8_:String = null;
         var _loc9_:* = undefined;
         var _loc10_:StarfishInfo = null;
         var _loc11_:StarfishInfo = null;
         var _loc12_:IAffix = null;
         var _loc13_:int = 0;
         var _loc14_:PalaceInfo = null;
         var _loc15_:IAffix = null;
         var _loc16_:int = 0;
         var _loc17_:String = null;
         var _loc18_:SkillInfoADT = null;
         var _loc2_:Object = param1.data;
         if(_loc2_.ret == 1)
         {
            _loc3_ = param1.callbackParames as Array;
            _loc4_ = MainData.getInstance().seaSoulData;
            _loc4_.seaSoulNum -= _loc3_[2];
            _loc5_ = _loc3_[1];
            _loc6_ = new Dictionary();
            for each(_loc7_ in _loc5_)
            {
               _loc11_ = SeaSoulManager.getStarfishInfoById(_loc7_);
               if(_loc6_.hasOwnProperty(_loc11_.addPropertyId))
               {
                  _loc6_[_loc11_.addPropertyId] += _loc11_.addPropertyValue;
               }
               else
               {
                  _loc6_[_loc11_.addPropertyId] = _loc11_.addPropertyValue;
               }
            }
            _loc8_ = Globalization.getString("seaSoul.16");
            for(_loc9_ in _loc6_)
            {
               _loc12_ = AffixManager.creatAffix(_loc9_,_loc6_[_loc9_]);
               _loc8_ += "<font color=\'#ffb932\'>" + _loc12_.print() + "</font>\n";
            }
            _loc10_ = SeaSoulManager.getStarfishInfoById(_loc3_[0]);
            if(_loc10_.deblokingSonPalace > 0)
            {
               _loc13_ = _loc10_.deblokingSonPalace;
               _loc14_ = SeaSoulManager.getPalaceInfoById(_loc13_);
               if(_loc14_.sonPalaceEffect == 1)
               {
                  _loc15_ = AffixManager.creatAffix(_loc14_.addPropertyId,_loc14_.addPropertyValue);
                  _loc8_ += StringUtil.substitute(Globalization.getString("seaSoul.22"),_loc14_.palaceName,_loc12_.print());
               }
               else
               {
                  _loc16_ = _loc14_.sonPalaceEffect == 2 ? _loc14_.sonPalaceNormalSkillId : _loc14_.sonPalaceRageSkillId;
                  _loc17_ = SkillAndBuffXMLManager.indexSkillName(_loc16_);
                  _loc8_ += StringUtil.substitute(Globalization.getString("seaSoul.17"),_loc14_.palaceName,_loc17_);
                  _loc18_ = new SkillInfoADT();
                  _loc18_.id = _loc16_;
                  if(_loc14_.sonPalaceEffect == 2)
                  {
                     MainData.getInstance().groupData.roleModle.addLearnedNormalSkill(_loc18_);
                  }
                  else if(_loc14_.sonPalaceEffect == 3)
                  {
                     MainData.getInstance().groupData.roleModle.addLearnedSkill(_loc16_);
                  }
               }
            }
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc8_,
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            _loc4_.openBigPalaceIds = _loc2_.curPalaceBigs;
            _loc4_.openPalaceIds = _loc2_.finishedPalaces;
            _loc4_.openStarfishIds = _loc2_.finishedStarfishes;
            _loc4_.updateAllStarfish();
            sendNotification(NoticeConst.SC_LIGHTEN_SEASTAR);
            sendNotification(NoticeConst.SC_LIGHTEN_SEASTAR_FIGHT);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("seaSoul.3"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      public function lightenPalace(param1:int, param2:Array, param3:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_LIGHTEN_PALACE,new SocketCallback(NetConst.RE_LIGHTEN_PALACE,[param1,param2,param3]),param1);
      }
      
      private function lightPalaceBack(param1:SocketDataEvent) : void
      {
         var _loc3_:Array = null;
         var _loc4_:SeaSoulData = null;
         var _loc5_:Array = null;
         var _loc6_:Dictionary = null;
         var _loc7_:String = null;
         var _loc8_:int = 0;
         var _loc9_:String = null;
         var _loc10_:* = undefined;
         var _loc11_:PalaceInfo = null;
         var _loc12_:Array = null;
         var _loc13_:int = 0;
         var _loc14_:int = 0;
         var _loc15_:StarfishInfo = null;
         var _loc16_:int = 0;
         var _loc17_:String = null;
         var _loc18_:SkillInfoADT = null;
         var _loc19_:IAffix = null;
         var _loc2_:Object = param1.data;
         if(_loc2_.ret == 1)
         {
            _loc3_ = param1.callbackParames as Array;
            _loc4_ = MainData.getInstance().seaSoulData;
            _loc4_.seaSoulNum -= _loc3_[2];
            _loc5_ = _loc3_[1];
            _loc6_ = new Dictionary();
            _loc7_ = "";
            for each(_loc8_ in _loc5_)
            {
               _loc11_ = SeaSoulManager.getPalaceInfoById(_loc8_);
               if(_loc8_ == _loc4_.curPalaceId && _loc4_.openStarfishIds.length > 0)
               {
                  _loc14_ = _loc4_.openStarfishIds.indexOf(_loc4_.curStarfishId);
                  _loc12_ = _loc11_.starfishIds.slice(_loc14_);
               }
               else
               {
                  _loc12_ = _loc11_.starfishIds;
               }
               for each(_loc13_ in _loc12_)
               {
                  _loc15_ = SeaSoulManager.getStarfishInfoById(_loc13_);
                  if(_loc6_.hasOwnProperty(_loc15_.addPropertyId))
                  {
                     _loc6_[_loc15_.addPropertyId] += _loc15_.addPropertyValue;
                  }
                  else
                  {
                     _loc6_[_loc15_.addPropertyId] = _loc15_.addPropertyValue;
                  }
               }
               if(_loc11_.sonPalaceEffect == 1)
               {
                  if(_loc6_.hasOwnProperty(_loc11_.addPropertyId))
                  {
                     _loc6_[_loc11_.addPropertyId] += _loc11_.addPropertyValue;
                  }
                  else
                  {
                     _loc6_[_loc11_.addPropertyId] = _loc11_.addPropertyValue;
                  }
               }
               else
               {
                  _loc16_ = _loc11_.sonPalaceEffect == 2 ? _loc11_.sonPalaceNormalSkillId : _loc11_.sonPalaceRageSkillId;
                  _loc17_ = SkillAndBuffXMLManager.indexSkillName(_loc16_);
                  _loc7_ += StringUtil.substitute(Globalization.getString("seaSoul.17"),_loc11_.palaceName,_loc17_);
                  _loc18_ = new SkillInfoADT();
                  _loc18_.id = _loc16_;
                  if(_loc11_.sonPalaceEffect == 2)
                  {
                     MainData.getInstance().groupData.roleModle.addLearnedNormalSkill(_loc18_);
                  }
                  else if(_loc11_.sonPalaceEffect == 3)
                  {
                     MainData.getInstance().groupData.roleModle.addLearnedSkill(_loc16_);
                  }
               }
            }
            _loc9_ = Globalization.getString("seaSoul.16");
            for(_loc10_ in _loc6_)
            {
               _loc19_ = AffixManager.creatAffix(_loc10_,_loc6_[_loc10_]);
               _loc9_ += "<font color=\'#ffb932\'>" + _loc19_.print() + "</font>\n";
            }
            _loc9_ += _loc7_;
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc9_,
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            _loc4_.openBigPalaceIds = _loc2_.curPalaceBigs;
            _loc4_.openPalaceIds = _loc2_.finishedPalaces;
            _loc4_.openStarfishIds = _loc2_.finishedStarfishes;
            _loc4_.updateAllStarfish();
            sendNotification(NoticeConst.SC_LIGHTEN_PALACE);
            sendNotification(NoticeConst.SC_LIGHTEN_SEASTAR_FIGHT);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("seaSoul.3"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      public function regCallBacker() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_REFINE_SEASOUL,this.refineSeaSoulBack);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_OPEN_NEXT_SOUL_PALACE,this.openNextPalaceBack);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_LIGHTEN_SEASTAR,this.lightenStarBack);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_LIGHTEN_PALACE,this.lightPalaceBack);
      }
      
      public function removeCallBacker() : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_REFINE_SEASOUL,this.refineSeaSoulBack);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_OPEN_NEXT_SOUL_PALACE,this.openNextPalaceBack);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_LIGHTEN_SEASTAR,this.lightenStarBack);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_LIGHTEN_PALACE,this.lightPalaceBack);
      }
   }
}

