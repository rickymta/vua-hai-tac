package game.modules.bag.proxy
{
   import game.data.MainData;
   import game.data.group.HeroDataUtil;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.data.pet.PetData;
   import game.data.pet.PetManager;
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.items.framework.interfaces.IBasicInterface;
   import game.items.framework.items.DirectUse;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.items.framework.items.MountsItem;
   import game.items.framework.templates.Template_Demon;
   import game.items.framework.templates.Template_DirectUse;
   import game.items.framework.templates.Template_Fragment;
   import game.items.framework.templates.Template_Gift;
   import game.items.framework.templates.Template_Mounts;
   import game.items.framework.templates.Template_PetEgg;
   import game.items.framework.templates.Template_RandomPacks;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.modules.guide.manager.GuideManager;
   import game.modules.guide.step.Step;
   import game.modules.rideDecoration.manager.DecorationInfo;
   import game.modules.rideDecoration.manager.DecorationManager;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class UseItemProxy extends Proxy
   {
      
      public static const NAME:String = "UseItemProxy";
      
      private var _isAllUse:Boolean;
      
      public function UseItemProxy(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
      }
      
      public function stopAllUse(param1:Boolean = true) : void
      {
         param1 && this._isAllUse && sendNotification(NoticeConst.USEITEM_STOPALLUSE);
         this._isAllUse = false;
      }
      
      public function itemCompound(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BAG_COMPOSITEITEM,this.itemCompound_Handler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BAG_COMPOSITEITEM,new SocketCallback(NetConst.RE_BAG_COMPOSITEITEM,[param1]),param1.gid,param1.itemID);
      }
      
      private function itemCompound_Handler(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:String = null;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:game.items.framework.items.Item = null;
         var _loc7_:IBasicInterface = null;
         var _loc8_:String = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BAG_COMPOSITEITEM,this.itemCompound_Handler);
         if(param1.data.composite_success == "ok")
         {
            _loc2_ = param1.data.bag_modify;
            _loc3_ = Globalization.getString("composite.7");
            for(_loc4_ in _loc2_)
            {
               _loc6_ = ItemFactory.creatItem(_loc2_[_loc4_]);
               MainData.getInstance().bagData.setGridItem(_loc4_,_loc6_);
            }
            for(_loc5_ in param1.data.item_get)
            {
               _loc7_ = ItemManager.getInstance().getItemTemplate(_loc5_);
               _loc8_ = "<font color=\'" + MessageReceive.parseColor(ItemQualityInfo.getQualityColor(_loc7_.quality)) + "\'>" + _loc7_.name + "</font>";
               _loc3_ += "\n" + _loc8_ + "*" + String(param1.data.item_get[_loc5_]);
            }
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc3_,
               "textFormat":TextFormatLib.format_0x00FF00_14px,
               "runTime":4
            });
         }
         else
         {
            if(param1.data.composite_success == "bagfull")
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("composite.2"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            if(param1.data.composite_success == "error")
            {
               PopUpCenter.alertWin("Hợp thành thất bại!");
            }
         }
      }
      
      public function useItem(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:Array = null;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:Object = null;
         var _loc11_:Array = null;
         var _loc12_:int = 0;
         var _loc13_:uint = 0;
         this._isAllUse = param1.isAllUse;
         var _loc2_:game.items.framework.items.Item = ItemManager.getInstance().getItemInstanceByID(param1.itemID);
         if(_loc2_ is DirectUse)
         {
            if(Template_DirectUse(_loc2_.template).achievetitle != 0)
            {
               if(MainData.getInstance().titeList.hasTitle(Template_DirectUse(_loc2_.template).achievetitle))
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("useItem.3"),
                     "textFormat":TextFormatLib.format_0xFF0000_12px
                  });
                  this.stopAllUse();
                  return;
               }
            }
            if(Template_DirectUse(_loc2_.template).use_getHtiditem_num != "")
            {
               _loc3_ = MainData.getInstance().bagData.userBag.getLastGridsNum();
               _loc4_ = Template_DirectUse(_loc2_.template).use_getHtiditem_num.split(",");
               _loc5_ = int(_loc4_.length);
               _loc6_ = MainData.getInstance().groupData.roleModle.htid;
               _loc7_ = [];
               _loc8_ = 0;
               while(_loc8_ < _loc5_)
               {
                  _loc7_ = _loc4_[_loc8_].split("|");
                  if(int(_loc7_[0]) == _loc6_)
                  {
                     break;
                  }
                  _loc8_++;
               }
               if(_loc3_ < _loc7_[2])
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.beibaolanbuzu,
                     "textFormat":TextFormatLib.format_0xFF0000_12px
                  });
                  this.stopAllUse();
                  return;
               }
            }
            if(MainData.getInstance().groupData.roleModle.level < Template_DirectUse(_loc2_.template).use_minRoleLv)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":StringUtil.substitute(Globalization.getString("useBagItem.1"),Template_DirectUse(_loc2_.template).name,Template_DirectUse(_loc2_.template).use_minRoleLv),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            if(MainData.getInstance().tavernData.hasAllHero(Template_DirectUse(_loc2_.template).use_getHtid) || MainData.getInstance().groupData.hasAllHero(Template_DirectUse(_loc2_.template).use_getHtid))
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":StringUtil.substitute(Globalization.getString("useBagItem.2"),Template_DirectUse(_loc2_.template).name),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            if(Template_DirectUse(_loc2_.template).use_getMountsDecoration != 0)
            {
               if(!MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step57))
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("petSys.137"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               _loc9_ = Template_DirectUse(_loc2_.template).use_getMountsDecoration;
               if(MainData.getInstance().rideDecorationData.isGetDecoration(_loc9_))
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("decotation.16"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
            }
         }
         if(_loc2_.template is Template_Gift || _loc2_.template is Template_RandomPacks)
         {
            _loc10_ = _loc2_.template;
            if(_loc10_ is Template_RandomPacks)
            {
               _loc3_ = MainData.getInstance().bagData.userBag.getLastGridsNum();
               if(_loc3_ < 1)
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.beibaolanbuzu,
                     "textFormat":TextFormatLib.format_0xFF0000_12px
                  });
                  this.stopAllUse();
                  return;
               }
            }
            else if(_loc10_ is Template_Gift)
            {
               _loc11_ = [];
               _loc12_ = _loc10_.getItemsNum + 1;
               _loc13_ = 1;
               while(_loc13_ < _loc12_)
               {
                  if(_loc10_["num" + _loc13_])
                  {
                     _loc11_.push({
                        "itemTempId":_loc10_["resID" + _loc13_],
                        "num":_loc10_["num" + _loc13_]
                     });
                  }
                  _loc13_++;
               }
               if(MainData.getInstance().bagData.userBag.checkBagIsFull(_loc11_))
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.beibaolanbuzu,
                     "textFormat":TextFormatLib.format_0xFF0000_12px
                  });
                  this.stopAllUse();
                  return;
               }
            }
            if(_loc10_.use_minRoleLv > MainData.getInstance().groupData.roleModle.level)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.renwudengjibuzu,
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               this.stopAllUse();
               return;
            }
            if(_loc10_.delayOpenTime > 0)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.dengdaishijianbuzu,
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               this.stopAllUse();
               return;
            }
            if(_loc10_.use_needItem != 0)
            {
               if(MainData.getInstance().bagData.userBag.numItems(_loc10_.use_needItem) == 0)
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.queshaosuoxuwupin,
                     "textFormat":TextFormatLib.format_0xFF0000_12px
                  });
                  this.stopAllUse();
                  return;
               }
               if(MainData.getInstance().bagData.userBag.numItems(_loc10_.use_needItem) < _loc10_.use_needNum)
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.suoxushuliangbuzu,
                     "textFormat":TextFormatLib.format_0xFF0000_12px
                  });
                  this.stopAllUse();
                  return;
               }
            }
            else
            {
               if(_loc10_.use_costBely > MainData.getInstance().userData.belly_num)
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.beilibuzudakai,
                     "textFormat":TextFormatLib.format_0xFF0000_12px
                  });
                  this.stopAllUse();
                  return;
               }
               if(_loc10_.use_costGold > MainData.getInstance().userData.gold_num)
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.jinbibuzudakai,
                     "textFormat":TextFormatLib.format_0xFF0000_12px
                  });
                  this.stopAllUse();
                  return;
               }
            }
         }
         if(_loc2_ is MountsItem)
         {
            if(!MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step57))
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("petSys.137"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
         }
         this._isAllUse && sendNotification(NoticeConst.USEITEM_STARTALLUSE);
         if(param1.hasOwnProperty("itemTemId"))
         {
            BabelTimeSocket.getInstance().regCallback(NetConst.RE_BAG_USEITEM,this.useItem_Handler);
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BAG_USEITEM,new SocketCallback(NetConst.RE_BAG_USEITEM,[param1]),param1.gid,param1.itemID,param1.num,param1.itemTemId);
         }
         else
         {
            BabelTimeSocket.getInstance().regCallback(NetConst.RE_BAG_USEITEM,this.useItem_Handler);
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BAG_USEITEM,new SocketCallback(NetConst.RE_BAG_USEITEM,[param1]),param1.gid,param1.itemID,param1.num);
         }
      }
      
      private function useItem_Handler(param1:SocketDataEvent) : void
      {
         var _loc5_:String = null;
         var _loc6_:int = 0;
         var _loc7_:String = null;
         var _loc8_:Object = null;
         var _loc9_:* = undefined;
         var _loc10_:Template_DirectUse = null;
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         var _loc13_:int = 0;
         var _loc14_:int = 0;
         var _loc15_:int = 0;
         var _loc16_:int = 0;
         var _loc17_:int = 0;
         var _loc18_:int = 0;
         var _loc19_:int = 0;
         var _loc20_:int = 0;
         var _loc21_:int = 0;
         var _loc22_:int = 0;
         var _loc23_:int = 0;
         var _loc24_:int = 0;
         var _loc25_:int = 0;
         var _loc26_:int = 0;
         var _loc27_:int = 0;
         var _loc28_:int = 0;
         var _loc29_:int = 0;
         var _loc30_:int = 0;
         var _loc31_:int = 0;
         var _loc32_:int = 0;
         var _loc33_:String = null;
         var _loc34_:int = 0;
         var _loc35_:String = null;
         var _loc36_:int = 0;
         var _loc37_:int = 0;
         var _loc38_:int = 0;
         var _loc39_:int = 0;
         var _loc40_:int = 0;
         var _loc41_:int = 0;
         var _loc42_:int = 0;
         var _loc43_:Array = null;
         var _loc44_:Array = null;
         var _loc45_:String = null;
         var _loc46_:int = 0;
         var _loc47_:DecorationInfo = null;
         var _loc48_:String = null;
         var _loc49_:String = null;
         var _loc50_:Array = null;
         var _loc51_:String = null;
         var _loc52_:int = 0;
         var _loc53_:int = 0;
         var _loc54_:int = 0;
         var _loc55_:game.items.framework.items.Item = null;
         var _loc56_:int = 0;
         var _loc57_:int = 0;
         var _loc58_:Object = null;
         var _loc59_:PetData = null;
         var _loc60_:game.items.framework.items.Item = null;
         var _loc61_:int = 0;
         var _loc62_:int = 0;
         var _loc63_:Array = null;
         var _loc64_:Array = null;
         var _loc65_:int = 0;
         var _loc66_:int = 0;
         var _loc67_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BAG_USEITEM,this.useItem_Handler);
         var _loc2_:int = 0;
         var _loc3_:Object = (param1.callbackParames as Array)[0];
         var _loc4_:game.items.framework.items.Item = ItemManager.getInstance().getItemInstanceByID(_loc3_.itemID);
         if(!param1.data)
         {
            _loc5_ = Globalization.shiyongshibai;
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc5_,
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            this.stopAllUse();
         }
         else if(param1.data.use_success)
         {
            _loc6_ = _loc4_.quality;
            _loc7_ = Globalization.shiyongchenggong;
            if(_loc4_.template is Template_DirectUse)
            {
               _loc10_ = _loc4_.template as Template_DirectUse;
               _loc11_ = Template_DirectUse(_loc4_.template).use_getBely_num;
               MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + _loc11_;
               _loc7_ = _loc7_ + ("\n" + Globalization.beili + " +" + _loc11_);
               _loc11_ && (_loc7_);
               _loc12_ = Template_DirectUse(_loc4_.template).use_getGold_num;
               MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num + _loc12_;
               _loc7_ = _loc7_ + ("\n" + Globalization.jinbi + " +" + _loc12_);
               _loc12_ && (_loc7_);
               _loc13_ = Template_DirectUse(_loc4_.template).use_getExperience_num;
               MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num + _loc13_;
               _loc7_ = _loc7_ + ("\n" + Globalization.yueli + " +" + _loc13_);
               _loc13_ && (_loc7_);
               MainData.getInstance().userData.blood_package = MainData.getInstance().userData.blood_package + Template_DirectUse(_loc4_.template).use_getBlood_num;
               MainData.getInstance().userData.food_num = MainData.getInstance().userData.food_num + Template_DirectUse(_loc4_.template).use_getFood_num;
               _loc14_ = Template_DirectUse(_loc4_.template).use_getMobility_num;
               MainData.getInstance().userData.cur_execution = MainData.getInstance().userData.cur_execution + _loc14_;
               _loc7_ = _loc7_ + ("\n" + Globalization.xingdongli + " +" + _loc14_);
               _loc14_ && (_loc7_);
               _loc15_ = Template_DirectUse(_loc4_.template).use_getPrestige_num;
               MainData.getInstance().userData.prestige_num = MainData.getInstance().userData.prestige_num + _loc15_;
               _loc7_ = _loc7_ + ("\n" + Globalization.shengwang + " +" + _loc15_);
               _loc15_ && (_loc7_);
               _loc7_ = _loc7_ + ("\n" + Globalization.getString("treasureSmith.33") + " +" + _loc16_);
               _loc16_ = Template_DirectUse(_loc4_.template).use_getEnergy_num;
               (_loc16_) && (_loc7_);
               _loc7_ = _loc7_ + ("\n" + Globalization.getString("Strengthen.100") + " +" + _loc17_);
               _loc17_ = Template_DirectUse(_loc4_.template).use_getElement_num;
               (_loc17_) && (_loc7_);
               _loc18_ = Template_DirectUse(_loc4_.template).use_getStarstone_num;
               MainData.getInstance().astrolabeData.stone = MainData.getInstance().astrolabeData.stone + _loc18_;
               _loc7_ = _loc7_ + ("\n" + Globalization.getString("useItem.1") + " +" + _loc19_);
               _loc19_ = Template_DirectUse(_loc4_.template).use_getHonour_num;
               (_loc19_) && (_loc7_);
               _loc7_ = _loc7_ + ("\n" + Globalization.getString("split.27") + " +" + _loc20_);
               _loc20_ = Template_DirectUse(_loc4_.template).use_getCrystal;
               (_loc20_) && (_loc7_);
               _loc7_ = _loc7_ + ("\n" + Globalization.getString("composite.13") + " +" + _loc21_);
               _loc21_ = Template_DirectUse(_loc4_.template).use_getHeroscore;
               (_loc21_) && (_loc7_);
               _loc7_ = _loc7_ + ("\n" + Globalization.getString("mailFeat") + " +" + _loc22_);
               _loc22_ = Template_DirectUse(_loc4_.template).use_getMerit;
               (_loc22_) && (_loc7_);
               _loc7_ = _loc7_ + ("\n" + Globalization.getString("infoMc.84") + " +" + _loc23_);
               _loc23_ = Template_DirectUse(_loc4_.template).use_getBbscore;
               (_loc23_) && (_loc7_);
               _loc7_ = _loc7_ + ("\n" + Globalization.getString("explore.117") + " +" + _loc24_);
               _loc24_ = Template_DirectUse(_loc4_.template).use_getGemessence;
               (_loc24_) && (_loc7_);
               _loc7_ = _loc7_ + ("\n" + Globalization.getString("infoMc.85") + " +" + _loc25_);
               _loc25_ = Template_DirectUse(_loc4_.template).use_getsealSoul;
               (_loc25_) && (_loc7_);
               _loc7_ = _loc7_ + ("\n" + Globalization.getString("infoMc.87") + "" + _loc26_);
               _loc26_ = Template_DirectUse(_loc4_.template).use_getZhizuored_num;
               (_loc26_) && (_loc7_);
               _loc7_ = _loc7_ + ("\n" + Globalization.getString("infoMc.86") + " +" + _loc27_);
               _loc27_ = Template_DirectUse(_loc4_.template).use_getXunbaored_num;
               (_loc27_) && (_loc7_);
               _loc7_ = _loc7_ + ("\n" + Globalization.getString("battle.89") + " +" + _loc28_);
               _loc28_ = Template_DirectUse(_loc4_.template).use_getTechnology;
               (_loc28_) && (_loc7_);
               _loc7_ = _loc7_ + ("\n" + Globalization.getString("elementSys.2") + " +" + _loc29_);
               _loc29_ = Template_DirectUse(_loc4_.template).use_get_ele_energy;
               (_loc29_) && (_loc7_);
               if(_loc29_ != 0)
               {
                  sendNotification(NoticeConst.REFRESH_ELEMENTSYS_ENUM,_loc29_);
               }
               _loc30_ = Template_DirectUse(_loc4_.template).ust_get_gem_exp;
               MainData.getInstance().userData.gem_exp = MainData.getInstance().userData.gem_exp + _loc30_;
               _loc7_ = _loc7_ + ("\n" + Globalization.getString("underGroundShop.8") + "+" + _loc30_);
               _loc30_ && (_loc7_);
               _loc7_ = _loc7_ + ("\n" + Globalization.getString("fashionRoomSuc.2") + "+" + _loc31_);
               _loc31_ = Template_DirectUse(_loc4_.template).ust_get_daimon_exp;
               (_loc31_) && (_loc7_);
               _loc7_ = _loc7_ + ("\n" + Globalization.getString("useItemLvHun.1") + " +" + _loc32_);
               _loc32_ = Template_DirectUse(_loc4_.template).use_get_green_soul;
               (_loc32_) && (_loc7_);
               _loc33_ = Template_DirectUse(_loc4_.template).use_getDomineer;
               _loc7_ = _loc7_ + ("\n" + Globalization.getString("Strengthen.175") + "+" + _loc34_);
               _loc34_ = Template_DirectUse(_loc4_.template).ust_get_sad;
               (_loc34_) && (_loc7_);
               if(_loc33_ != "")
               {
                  _loc43_ = _loc33_.split("|");
                  _loc7_ += "\n";
                  if(_loc43_[0] == "1")
                  {
                     _loc7_ += Globalization.getString("ManlyModule.2");
                  }
                  else if(_loc43_[0] == "2")
                  {
                     _loc7_ += Globalization.getString("ManlyModule.3");
                  }
                  else if(_loc43_[0] == "3")
                  {
                     _loc7_ += Globalization.getString("ManlyModule.4");
                  }
                  else if(_loc43_[0] == "4")
                  {
                     _loc7_ += Globalization.getString("manlyRoleHero.7");
                  }
                  else if(_loc43_[0] == "5")
                  {
                     _loc7_ += Globalization.getString("manlySawlu.1");
                  }
                  _loc7_ += " +" + _loc43_[1];
               }
               _loc35_ = Template_DirectUse(_loc4_.template).use_getBoat_strong;
               if(_loc35_ != "")
               {
                  _loc44_ = _loc35_.split("|");
                  if(_loc44_[0] != 0)
                  {
                     _loc7_ += "\n" + Globalization.getString("worldBoatStr.7") + " +" + _loc44_[0];
                  }
                  if(_loc44_[1] != 0)
                  {
                     _loc7_ += "\n" + Globalization.getString("worldBoatStr.8") + " +" + _loc44_[1];
                  }
                  if(_loc44_[2] != 0)
                  {
                     _loc7_ += "\n" + Globalization.getString("worldBoatStr.9") + " +" + _loc44_[2];
                  }
               }
               _loc36_ = Template_DirectUse(_loc4_.template).use_getPurplesoul_num;
               MainData.getInstance().userData._purpleSoul = MainData.getInstance().userData._purpleSoul + _loc36_;
               _loc7_ = _loc7_ + ("\n" + Globalization.getString("useItem.2") + " +" + _loc36_);
               _loc36_ && (_loc7_);
               _loc37_ = Template_DirectUse(_loc4_.template).use_getExp_num;
               MainData.getInstance().groupData.roleModle.exp = MainData.getInstance().groupData.roleModle.exp + _loc37_;
               _loc7_ = _loc7_ + ("\n" + "EXP +" + _loc37_);
               _loc37_ && (_loc7_);
               if(Template_DirectUse(_loc4_.template).specialefficiency != "")
               {
                  facade.sendNotification(NoticeConst.FLOWERS_BEGIN_BY_TIMES,{
                     "playTimes":1,
                     "playClassKey":Template_DirectUse(_loc4_.template).specialefficiency
                  });
               }
               if(_loc18_ > 0)
               {
                  _loc7_ += "\n" + StringUtil.substitute(Globalization.getString("bag.68"),"<font color=\'#ffffff\'>" + _loc18_ + "</font>");
               }
               if(Template_DirectUse(_loc4_.template).use_getXunbao_num > 0)
               {
                  _loc7_ += "\n" + StringUtil.substitute(Globalization.getString("infoMc.52"),Template_DirectUse(_loc4_.template).use_getXunbao_num);
               }
               if(Template_DirectUse(_loc4_.template).use_getZhizuo_num > 0)
               {
                  _loc7_ += "\n" + StringUtil.substitute(Globalization.getString("infoMc.53"),Template_DirectUse(_loc4_.template).use_getZhizuo_num);
               }
               _loc7_ = _loc7_ + ("\n" + StringUtil.substitute(Globalization.getString("useItem.6"),_loc38_));
               _loc38_ = Template_DirectUse(_loc4_.template).use_getImprint_num;
               (_loc38_) && (_loc7_);
               _loc7_ = _loc7_ + ("\n" + StringUtil.substitute(Globalization.getString("useItem.7"),_loc39_));
               _loc39_ = Template_DirectUse(_loc4_.template).use_getGemjifen_num;
               (_loc39_) && (_loc7_);
               if(_loc10_.use_getZhangong > 0)
               {
                  _loc7_ += "\n" + StringUtil.substitute(Globalization.getString("useItem.10"),_loc10_.use_getZhangong);
               }
               if(_loc10_.use_getDemonKernel > 0)
               {
                  _loc7_ += "\n" + Globalization.getString("finestrength.7") + " +" + _loc10_.use_getDemonKernel;
               }
               if(_loc10_.use_getElementExp > 0)
               {
                  _loc7_ += "\n" + Globalization.getString("finestrength.21") + " +" + _loc10_.use_getElementExp;
               }
               if(_loc10_.use_getFame > 0)
               {
                  _loc7_ += "\n" + Globalization.getString("StrongWorldPoint.1") + " +" + _loc10_.use_getFame;
               }
               if(_loc10_.ust_get_jizhan_num > 0)
               {
                  _loc7_ += "\n" + Globalization.getString("hireHero.67") + " +" + _loc10_.ust_get_jizhan_num;
               }
               _loc40_ = Template_DirectUse(_loc4_.template).use_getHtid;
               if(_loc40_ != 0)
               {
                  MainData.getInstance().tavernData.addHeroID2RecruitList(_loc40_);
                  _loc45_ = "#" + ItemQualityInfo.getQualityColor(_loc6_).toString(16);
                  _loc7_ = StringUtil.substitute(Globalization.getString("bag.69"),_loc45_,HeroDataUtil.indexHeroNameBytid(_loc40_));
                  sendNotification(NoticeConst.SHOW_CANRECURITHERO,_loc40_);
               }
               _loc7_ = _loc7_ + ("\n" + StringUtil.substitute(Globalization.getString("useLuckShop.1"),_loc41_));
               _loc41_ = Template_DirectUse(_loc4_.template).use_get_junior_num;
               (_loc41_) && (_loc7_);
               _loc7_ = _loc7_ + ("\n" + StringUtil.substitute(Globalization.getString("useLuckShop.2"),_loc42_));
               _loc42_ = Template_DirectUse(_loc4_.template).use_get_senior_num;
               (_loc42_) && (_loc7_);
               if(Template_DirectUse(_loc4_.template).use_getMountsDecoration != 0)
               {
                  _loc46_ = Template_DirectUse(_loc4_.template).use_getMountsDecoration;
                  MainData.getInstance().rideDecorationData.addDecorationById(_loc46_);
                  _loc47_ = DecorationManager.getDecorationInfoById(_loc46_);
                  _loc48_ = "#" + ItemQualityInfo.getQualityColor(_loc47_.decorationQuality).toString(16);
                  _loc7_ += "\n" + StringUtil.substitute(Globalization.getString("decotation.17"),_loc48_,_loc47_.decorationName);
                  sendNotification(NoticeConst.CS_RIDE_DECORATION_PROPERTY);
               }
            }
            else if(_loc4_.template is Template_Gift)
            {
               MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num - Template_Gift(_loc4_.template).use_costBely;
               MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - Template_Gift(_loc4_.template).use_costGold;
            }
            else if(_loc4_.template is Template_RandomPacks)
            {
               MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num - Template_RandomPacks(_loc4_.template).use_costBely;
               MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - Template_RandomPacks(_loc4_.template).use_costGold;
               if(Template_RandomPacks(_loc4_.template).specialefficiency != "")
               {
                  sendNotification(NoticeConst.FLOWERS_BEGIN_BY_TIMES,{
                     "playTimes":1,
                     "playClassKey":Template_RandomPacks(_loc4_.template).specialefficiency
                  });
               }
            }
            else if(_loc4_.template is Template_Fragment)
            {
               _loc2_ = Template_Fragment(_loc4_.template).aimItem;
               _loc49_ = ItemManager.getInstance().getItemTemplate(String(_loc2_)).name;
               _loc49_ = "<font color=\'" + MessageReceive.parseColor(ItemQualityInfo.getQualityColor(_loc4_.quality)) + "\'>" + _loc49_ + "</font>";
               _loc7_ = StringUtil.substitute(Globalization.suipianhechengsuccess,_loc49_);
            }
            else if(_loc4_.template is Template_Mounts)
            {
               MainData.getInstance().rideHouseData.ridids.push(Template_Mounts(_loc4_.template).use_getItem);
               _loc7_ = StringUtil.substitute(Globalization.getString("useItem.8"),_loc4_.name);
               sendNotification(NoticeConst.CS_FRESH__PROPERTY);
            }
            else if(_loc4_.template is Template_Demon)
            {
               if(param1.data.use_success)
               {
                  MainData.getInstance().spiritGroupData.va_elvesinfo = param1.data.genius_modify.va_elvesinfo;
                  _loc50_ = [];
                  for(_loc51_ in param1.data.genius_modify.va_elvesinfo.elvesInfo)
                  {
                     _loc50_.push(int(_loc51_));
                  }
                  _loc50_.sort(Array.NUMERIC);
                  _loc52_ = int(_loc50_[_loc50_.length - 1]);
                  _loc53_ = int(param1.data.genius_modify.va_elvesinfo.elvesInfo[_loc52_].elveTid);
                  if(MainData.getInstance().spiritBookData.available)
                  {
                     _loc54_ = MainData.getInstance().spiritBookData.hasSpiritIdArr.indexOf(_loc53_);
                     if(_loc54_ == -1)
                     {
                        MainData.getInstance().spiritBookData.hasSpiritIdArr.push(_loc53_);
                        MainData.getInstance().spiritBookData.totalPropValueAdd();
                     }
                  }
               }
               sendNotification(NoticeConst.REFRESH_SPIRITBOOK_FIGHT);
               sendNotification(NoticeConst.SC_USE_SPIRITITEM_SUCCESS);
               _loc7_ = Globalization.getString("spirit.17");
            }
            _loc8_ = param1.data.bag_modify;
            for(_loc9_ in _loc8_)
            {
               _loc55_ = MainData.getInstance().bagData.getGridItem(int(_loc9_));
               _loc56_ = _loc55_ ? _loc55_.itemTemplateID : 0;
               _loc57_ = _loc55_ ? _loc55_.item_num : 0;
               _loc4_ = ItemFactory.creatItem(_loc8_[_loc9_]);
               if((Boolean(_loc4_)) && Boolean(_loc2_ == 0) && _loc4_.item_id != _loc3_.itemID)
               {
                  if(_loc56_ == _loc4_.itemTemplateID)
                  {
                     _loc57_ = _loc4_.item_num - _loc57_;
                  }
                  else
                  {
                     _loc57_ = _loc4_.item_num;
                  }
                  _loc7_ += "\n<br><font color=\'#ffffff\'>" + Globalization.huode + "</font><font color=\'" + MessageReceive.parseColor(ItemQualityInfo.getQualityColor(_loc4_.quality)) + "\'>" + _loc4_.name + "*" + _loc57_ + "  </font>";
               }
               MainData.getInstance().bagData.setGridItem(int(_loc9_),_loc4_);
            }
            sendNotification(NoticeConst.SC_REFINE_SEASOUL);
            if(_loc3_.hasOwnProperty("itemTemId"))
            {
               sendNotification(NoticeConst.USE_CHOOSE_ITEM,_loc3_.itemTemId);
            }
            if(param1.data.pet_modify.hasOwnProperty("tid"))
            {
               _loc58_ = param1.data.pet_modify;
               _loc59_ = PetManager.instance.getPetDataByTempID(_loc58_.tid);
               _loc59_.setData(_loc58_);
               _loc60_ = ItemManager.getInstance().getItemInstanceByID(_loc3_.itemID);
               _loc61_ = Template_PetEgg(_loc60_.template).petEggType;
               if(_loc61_ == 1)
               {
                  if(MainData.getInstance().petGroupData.available)
                  {
                     MainData.getInstance().petGroupData.addPet(_loc59_);
                  }
                  _loc7_ += StringUtil.substitute(Globalization.getString("petSys.46"),"<font color=\'" + MessageReceive.parseColor(ItemQualityInfo.getQualityColor(_loc6_)) + "\'>" + _loc59_.name + "</font>");
               }
               else
               {
                  if(MainData.getInstance().petDeputyData.available)
                  {
                     MainData.getInstance().petDeputyData.addPet(_loc59_);
                  }
                  _loc7_ += StringUtil.substitute(Globalization.getString("bag.79"),"<font color=\'" + MessageReceive.parseColor(ItemQualityInfo.getQualityColor(_loc6_)) + "\'>" + _loc59_.name + "</font>");
                  _loc63_ = MainData.getInstance().copetRoomData.copetIds.slice();
                  _loc64_ = MainData.getInstance().copetRoomData.needAddPetIdStr.split("|");
                  _loc65_ = _loc64_.indexOf(_loc59_.tid.toString());
                  _loc66_ = _loc63_.indexOf(_loc59_.tid);
                  if(_loc66_ == -1 && _loc65_ != -1)
                  {
                     _loc63_.push(_loc59_.tid);
                     MainData.getInstance().copetRoomData.copetIds = _loc63_;
                     sendNotification(NoticeConst.CS_COPETCHANGEFIGHT);
                  }
               }
               if(_loc3_.hasOwnProperty("guide"))
               {
                  GuideManager.getInstance().nextStep(Step.PETEGG);
               }
               else if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step1) && _loc61_ == 1)
               {
                  sendNotification(NoticeConst.SC_PET_USEPETEGG_SUC,_loc59_);
               }
               _loc62_ = MainData.getInstance().petRoomData.petsArr.indexOf(_loc59_.petModel);
               if(_loc62_ == -1)
               {
                  sendNotification(NoticeConst.CS_UPDATA_PETROOM_INFO);
               }
            }
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc7_,
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            if(this._isAllUse)
            {
               _loc67_ = MainData.getInstance().bagData.userBag.numItem(_loc3_.itemID);
               if(_loc67_ > 0)
               {
                  this.useItem(_loc3_);
               }
               else
               {
                  this.stopAllUse();
               }
            }
         }
         else
         {
            if(_loc4_.template is Template_DirectUse && Template_DirectUse(_loc4_.template).hasOwnProperty("use_getBoat_strong") && Object(param1.data).hasOwnProperty("errcode"))
            {
               switch(param1.data.errcode)
               {
                  case 1:
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("worldBostStr.25"),
                        "textFormat":TextFormatLib.format_0xFF0000_14px
                     });
                     break;
                  case 2:
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("worldBostStr.26"),
                        "textFormat":TextFormatLib.format_0xFF0000_14px
                     });
                     break;
                  case 3:
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("worldBostStr.27"),
                        "textFormat":TextFormatLib.format_0xFF0000_14px
                     });
               }
            }
            if(_loc4_.template is Template_RandomPacks)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.beibaolanbuzu,
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
            }
            else if(_loc4_.template is Template_Mounts)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("useItem.9"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
            }
            else
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.shiyongshibai,
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
            }
            this.stopAllUse();
         }
      }
   }
}

