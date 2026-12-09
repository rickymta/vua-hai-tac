package gemExplore.proxy
{
   import flash.geom.Point;
   import game.CheckIsToday;
   import game.data.MainData;
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.items.framework.interfaces.IGemInterface;
   import game.items.framework.items.Gem;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.modules.guide.manager.GuideManager;
   import game.modules.guide.step.Step;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import game.xmlParsers.user.VIPManager;
   import gemExplore.exploreData.ExploreData;
   import gemExplore.util.ExploreUtil;
   import gemExplore.view.ExploreTopSpeedWindow;
   import gemExplore.view.ui.ExploreGemMainUI;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class GemExploreProxy extends Proxy
   {
      
      public static const NAME:String = "GemExploreProxy";
      
      private var _getItemsArr:Array = [];
      
      private var _freeNum:int = 0;
      
      public var hasNewGem:Boolean = false;
      
      public var gemIntegral:Number;
      
      public var gemCream:Number;
      
      public var flag:Boolean = true;
      
      private var preScenePos:int = 0;
      
      public function GemExploreProxy(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      public function get userBelly() : Number
      {
         return MainData.getInstance().userData.belly_num;
      }
      
      public function get userVip() : int
      {
         return MainData.getInstance().userData.vip;
      }
      
      public function getGoldExploreInfo(param1:int) : Array
      {
         var _loc3_:int = 0;
         var _loc4_:Array = null;
         var _loc2_:Array = VIPManager.instance.getVIPDataByVIP(this.userVip).goldExploreInfo();
         if(_loc2_.length == 0)
         {
            return [];
         }
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            if(_loc2_[_loc3_][0].split("|")[0] == param1)
            {
               return [_loc2_[_loc3_][0].split("|")[1] - 1,_loc2_[_loc3_][0].split("|")[2]];
            }
            _loc3_++;
         }
         return [];
      }
      
      public function get freeNum() : int
      {
         return this._freeNum;
      }
      
      public function get lastExploreTime() : Number
      {
         return data.explore_time * 1000;
      }
      
      public function get itemsInfo() : Array
      {
         return data.items as Array;
      }
      
      public function get getItemArr() : Array
      {
         return this._getItemsArr;
      }
      
      public function isGemPosFull() : Boolean
      {
         if(this.itemsInfo.length < ExploreGemMainUI.GEM_NUM_MAX)
         {
            return false;
         }
         return true;
      }
      
      public function getRubbishItem() : Array
      {
         var _loc2_:Object = null;
         var _loc1_:Array = [];
         for each(_loc2_ in this.itemsInfo)
         {
            if(ExploreUtil.isRubbishGem(_loc2_.item_template_id))
            {
               _loc1_.push(_loc2_.item_template_id);
            }
         }
         return _loc1_;
      }
      
      public function get sceneStatus() : Array
      {
         return data.pos;
      }
      
      public function handlerCommand(param1:String, param2:*) : void
      {
         var _loc3_:Object = null;
         var _loc4_:Array = null;
         _loc3_ = param2;
         switch(param1)
         {
            case NoticeConst.CS_GETEXPLORE_INFO:
               BabelTimeSocket.getInstance().regCallback(NetConst.RE_GETEXPLORE_INFO,this.onGetGemHandler);
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GETEXPLORE_INFO,new SocketCallback(NetConst.RE_GETEXPLORE_INFO),_loc3_.exploreId,ExploreTopSpeedWindow.SAVE_KEY);
               break;
            case NoticeConst.CS_EXPLORE:
               this.hasNewGem = false;
               BabelTimeSocket.getInstance().regCallback(NetConst.RE_EXPLORE,this.onExploreHandler);
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_EXPLORE,new SocketCallback(NetConst.RE_EXPLORE,[_loc3_.scenePos,_loc3_.spend,_loc3_.scenePoint]),_loc3_.exploreId,_loc3_.scenePos,ExploreTopSpeedWindow.SAVE_INFO[0]);
               break;
            case NoticeConst.CS_SALE_ITEM:
               BabelTimeSocket.getInstance().regCallback(NetConst.RE_SALE_ITEM,this.onSaleHandler);
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SALE_ITEM,new SocketCallback(NetConst.RE_SALE_ITEM,[_loc3_.itemPos,_loc3_.itemId,_loc3_.itemPointArr]),_loc3_.exploreId,_loc3_.itemId);
               break;
            case NoticeConst.CS_GOLD_EXPLORE:
               this.hasNewGem = false;
               BabelTimeSocket.getInstance().regCallback(NetConst.RE_GOLD_EXPLORE,this.onGoldExploreHandler);
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GOLD_EXPLORE,new SocketCallback(NetConst.RE_GOLD_EXPLORE,[_loc3_.scenePos,_loc3_.spendGold]),_loc3_.exploreId,_loc3_.scenePos,ExploreTopSpeedWindow.SAVE_INFO[0]);
               break;
            case NoticeConst.CS_GET_ITEM:
               BabelTimeSocket.getInstance().regCallback(NetConst.RE_GET_ITEM,this.onGetItemHandler);
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_ITEM,new SocketCallback(NetConst.RE_GET_ITEM),_loc3_.exploreId);
               break;
            case NoticeConst.CS_GET_ITEM_ONE:
               BabelTimeSocket.getInstance().regCallback(NetConst.RE_GET_ITEM,this.onGetItemHandler);
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_ITEM,new SocketCallback(NetConst.RE_GET_ITEM,[_loc3_.itemPos,_loc3_.itemId]),_loc3_.exploreId,_loc3_.itemId);
               break;
            case NoticeConst.CS_GEM_EXCHANGE:
               BabelTimeSocket.getInstance().regCallback(NetConst.RE_GEM_EXCHANGE,this.onExchangeHandler);
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GEM_EXCHANGE,new SocketCallback(NetConst.RE_GEM_EXCHANGE,[_loc3_.srcItemIds,_loc3_.targetTempId,_loc3_.needPoint,_loc3_.needCream]),_loc3_.srcItemIds,_loc3_.targetTempId);
               break;
            case NoticeConst.CS_TOPSPEED_EXPLORE_SAVEINFO:
               BabelTimeSocket.getInstance().regCallback(NetConst.RE_SET_USER_CONFIG_SAVEINFO,this.onSaveInfoHandler);
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SET_USER_CONFIG_SAVEINFO,new SocketCallback(NetConst.RE_SET_USER_CONFIG_SAVEINFO,[ExploreTopSpeedWindow.SAVE_KEY,_loc3_]),ExploreTopSpeedWindow.SAVE_KEY,_loc3_);
               break;
            case NoticeConst.CS_GET_TOPSPEED_EXPLORE_SAVEINFO:
               BabelTimeSocket.getInstance().regCallback(NetConst.RE_GET_USER_CONFIG_SAVEINFO,this.onGetSaveInfoHandler);
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_USER_CONFIG_SAVEINFO,new SocketCallback(NetConst.RE_GET_USER_CONFIG_SAVEINFO));
               break;
            case NoticeConst.CS_TOPSPEED_EXPLORE:
               this.hasNewGem = false;
               _loc4_ = _loc3_ as Array;
               BabelTimeSocket.getInstance().regCallback(NetConst.RE_TOPSPEED_EXPLORE,this.onTopSpeedExploreHandler);
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TOPSPEED_EXPLORE,new SocketCallback(NetConst.RE_TOPSPEED_EXPLORE,_loc4_),_loc4_[0],_loc4_[1],_loc4_[2]);
               break;
            case NoticeConst.CS_GEM_INTEGRAL_POINT:
               BabelTimeSocket.getInstance().regCallback(NetConst.RE_GEM_INTEGRAL_POINT,this.getGemIntegralBack);
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GEM_INTEGRAL_POINT,new SocketCallback(NetConst.RE_GEM_INTEGRAL_POINT));
               break;
            case NoticeConst.CS_GEM_EXCHANGEALL:
               this.flag = _loc3_.flag;
               BabelTimeSocket.getInstance().regCallback(NetConst.RE_GEM_EXCHANGEALL,this.onAllGemExchange);
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GEM_EXCHANGE,new SocketCallback(NetConst.RE_GEM_EXCHANGEALL,[_loc3_.num]),[_loc3_.srcItemIds],_loc3_.targetTempId);
         }
      }
      
      public function onAllGemExchange(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:* = undefined;
         var _loc4_:Array = null;
         var _loc5_:Array = null;
         var _loc6_:int = 0;
         var _loc7_:Item = null;
         var _loc8_:int = 0;
         var _loc9_:Object = null;
         var _loc10_:String = null;
         if(param1.data.exchange_success)
         {
            _loc2_ = param1.data.bag_modify;
            for(_loc3_ in _loc2_)
            {
               _loc7_ = ItemFactory.creatItem(_loc2_[_loc3_]);
               MainData.getInstance().bagData.setGridItem(_loc3_,_loc7_);
            }
            sendNotification(NoticeConst.SC_GEMINLAY_FUSE);
            _loc4_ = [];
            _loc5_ = this.getGemFromUserBag();
            _loc6_ = 0;
            while(_loc6_ < _loc5_.length)
            {
               if(Gem(_loc5_[_loc6_]).exp == 0 && Gem(_loc5_[_loc6_]).quality == 6)
               {
                  _loc4_.push(Gem(_loc5_[_loc6_]));
               }
               _loc6_++;
            }
            if(this.flag)
            {
               this.flag = false;
               _loc8_ = int(param1.callbackParames[0]);
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":StringUtil.substitute(Globalization.getString("gem.32"),_loc8_),
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
            }
            if(_loc4_.length > 0)
            {
               _loc9_ = {
                  "srcItemIds":Gem(_loc4_[0]).item_id,
                  "targetTempId":int("42005"),
                  "flag":false
               };
               _loc10_ = "CS_GEM_EXCHANGEALL";
               this.handlerCommand(_loc10_,_loc9_);
            }
         }
      }
      
      private function getGemFromUserBag() : Array
      {
         var condition:Function = null;
         condition = function(param1:Item):Boolean
         {
            return param1.template is IGemInterface;
         };
         return MainData.getInstance().bagData.userBag.getItemsByCondition(condition).sortOn("item_id",Array.NUMERIC);
      }
      
      private function onSaveInfoHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_SET_USER_CONFIG_SAVEINFO,this.onSaveInfoHandler);
         if(param1.data != "ok")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("explore.69")});
            return;
         }
         ExploreTopSpeedWindow.SAVE_INFO = param1.callbackParames[1];
         sendNotification(NoticeConst.SC_SET_CONFIG_SAVEINFO);
         if(ExploreTopSpeedWindow.isNormalSave)
         {
            ExploreTopSpeedWindow.isNormalSave = true;
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("explore.72")});
         }
      }
      
      private function onGetSaveInfoHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GET_USER_CONFIG_SAVEINFO,this.onGetSaveInfoHandler);
         if(param1.data[ExploreTopSpeedWindow.SAVE_KEY] is int)
         {
            ExploreTopSpeedWindow.SAVE_INFO[0] = param1.data[ExploreTopSpeedWindow.SAVE_KEY];
         }
         else if(param1.data[ExploreTopSpeedWindow.SAVE_KEY] is Array)
         {
            ExploreTopSpeedWindow.SAVE_INFO = param1.data[ExploreTopSpeedWindow.SAVE_KEY];
         }
         sendNotification(NoticeConst.SC_GET_TOPSPEED_EXPLORE_SAVEINFO);
      }
      
      private function onTopSpeedExploreHandler(param1:SocketDataEvent) : void
      {
         var effectArray:Array;
         var sendFunc0:Function;
         var items:Array;
         var sendFunc3:Function;
         var sendFunc4:Function;
         var cost_belly:int = 0;
         var count_fiveStar:int = 0;
         var count_sixStar:int = 0;
         var item:Object = null;
         var getExp:int = 0;
         var saleBelly:int = 0;
         var itemTemId:String = null;
         var itemQuality:int = 0;
         var sendFunc1:Function = null;
         var sendFunc2:Function = null;
         var e:SocketDataEvent = param1;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TOPSPEED_EXPLORE,this.onTopSpeedExploreHandler);
         if(e.data.ret != "ok")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("explore.70")});
            return;
         }
         data.pos = e.data.pos;
         effectArray = [];
         cost_belly = int(e.data.cost_belly);
         MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num - cost_belly;
         sendFunc0 = function():void
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":StringUtil.substitute(Globalization.getString("explore.63"),cost_belly)});
         };
         effectArray.push(sendFunc0);
         count_fiveStar = 0;
         count_sixStar = 0;
         items = e.data.items as Array;
         for each(item in items)
         {
            itemTemId = item.item_template_id;
            itemQuality = int(ItemManager.getInstance().getItemTemplate(itemTemId).quality);
            if(itemQuality == 5)
            {
               count_fiveStar++;
            }
            else if(itemQuality == 6)
            {
               count_sixStar++;
            }
            data.items.push(item);
            this.hasNewGem = true;
         }
         if(count_sixStar > 0)
         {
            sendFunc1 = function():void
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":StringUtil.substitute(Globalization.getString("explore.64"),count_sixStar)});
            };
            effectArray.push(sendFunc1);
         }
         if(count_fiveStar > 0)
         {
            sendFunc2 = function():void
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":StringUtil.substitute(Globalization.getString("explore.65"),count_fiveStar)});
            };
            effectArray.push(sendFunc2);
         }
         getExp = int(e.data.gem_exp);
         MainData.getInstance().userData.gem_exp = MainData.getInstance().userData.gem_exp + getExp;
         sendFunc3 = function():void
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":StringUtil.substitute(Globalization.getString("explore.66"),getExp)});
         };
         effectArray.push(sendFunc3);
         saleBelly = int(e.data.trash_belly);
         MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + saleBelly;
         sendFunc4 = function():void
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":StringUtil.substitute(Globalization.getString("explore.67"),saleBelly)});
         };
         effectArray.push(sendFunc4);
         if(MainData.getInstance().userData.belly_num < 0)
         {
            MainData.getInstance().userData.belly_num = 0;
         }
         ExploreTopSpeedWindow.isTopSpeedExplore = false;
         sendNotification(NoticeConst.SC_TOPSPEED_EXPLORE,{
            "getExp":getExp,
            "effectSendFuncs":effectArray
         });
      }
      
      private function onGetGemHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:Date = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GETEXPLORE_INFO,this.onGetGemHandler);
         if(param1.data.hasOwnProperty("explore_time"))
         {
            _loc2_ = TimeManager.setTimezoneOffset(param1.data.explore_time * 1000);
            param1.data.explore_time = _loc2_.time / 1000;
         }
         if(param1.data.hasOwnProperty("config"))
         {
            ExploreTopSpeedWindow.bellyCollection = param1.data.config.quick_explore_arr as Array;
            ExploreTopSpeedWindow.SAVE_INFO[1] = param1.data.config.default_quick_explore;
         }
         if(param1.data.hasOwnProperty(ExploreTopSpeedWindow.SAVE_KEY))
         {
            if(param1.data[ExploreTopSpeedWindow.SAVE_KEY] is int)
            {
               ExploreTopSpeedWindow.SAVE_INFO[0] = param1.data[ExploreTopSpeedWindow.SAVE_KEY];
            }
            else if(param1.data[ExploreTopSpeedWindow.SAVE_KEY] is Array)
            {
               ExploreTopSpeedWindow.SAVE_INFO = param1.data[ExploreTopSpeedWindow.SAVE_KEY];
            }
         }
         else
         {
            ExploreTopSpeedWindow.SAVE_INFO[0] = 0;
         }
         setData(param1.data);
         this.gemIntegral = Number(param1.data.matrix_score);
         this.gemCream = Number(param1.data.matrix_elite);
         this._freeNum = CheckIsToday.isTodayUse(this.lastExploreTime) ? 0 : 1;
         sendNotification(NoticeConst.SC_GETEXPLORE_INFO);
      }
      
      private function onExploreHandler(param1:SocketDataEvent) : void
      {
         var _loc6_:Boolean = false;
         var _loc7_:Object = null;
         var _loc8_:int = 0;
         var _loc9_:String = null;
         var _loc10_:String = null;
         var _loc11_:Label = null;
         var _loc12_:int = 0;
         var _loc13_:String = null;
         var _loc14_:int = 0;
         var _loc15_:uint = 0;
         var _loc16_:int = 0;
         var _loc17_:int = 0;
         var _loc18_:String = null;
         var _loc19_:String = null;
         var _loc20_:int = 0;
         var _loc21_:uint = 0;
         var _loc22_:String = null;
         var _loc23_:int = 0;
         var _loc24_:uint = 0;
         var _loc25_:String = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_EXPLORE,this.onExploreHandler);
         var _loc2_:int = int(param1.callbackParames[0]);
         var _loc3_:int = int(param1.callbackParames[1]);
         var _loc4_:String = String(param1.data.ret);
         var _loc5_:Point = param1.callbackParames[2];
         if(_loc4_ == "ok")
         {
            this._freeNum = 0;
            if(CheckIsToday.isTodayUse(this.lastExploreTime))
            {
               MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num - _loc3_;
            }
            data.explore_time = int(TimeManager.getInstance().getTime() / 1000);
            _loc7_ = param1.data.item;
            _loc8_ = int(param1.data.newPos);
            _loc9_ = "";
            if(_loc2_ != 0)
            {
               data.pos[_loc2_] = 0;
            }
            if(_loc7_ != null)
            {
               if(ExploreTopSpeedWindow.SAVE_INFO[0] > 0)
               {
                  if(_loc7_ != 0)
                  {
                     _loc13_ = _loc7_.item_template_id;
                     _loc9_ = ItemManager.getInstance().getItemTemplate(_loc13_).name;
                     _loc14_ = int(ItemManager.getInstance().getItemTemplate(_loc13_).quality);
                     _loc15_ = uint(ItemQualityInfo.getQualityColor(_loc14_));
                     _loc9_ = "<font color=\'" + MessageReceive.parseColor(_loc15_) + "\'>" + _loc9_ + "</font>";
                     data.items.push(_loc7_);
                     this.hasNewGem = true;
                  }
                  else
                  {
                     _loc16_ = int(param1.data.trash_belly);
                     _loc17_ = int(param1.data.gem_exp);
                     if(_loc16_ > 0)
                     {
                        MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + _loc16_;
                        sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":StringUtil.substitute(Globalization.getString("explore.67"),_loc16_)});
                     }
                     if(_loc17_ > 0)
                     {
                        _loc18_ = param1.data.item_tpl_id;
                        _loc19_ = ItemManager.getInstance().getItemTemplate(_loc18_).name;
                        _loc20_ = int(ItemManager.getInstance().getItemTemplate(_loc18_).quality);
                        _loc21_ = uint(ItemQualityInfo.getQualityColor(_loc20_));
                        _loc19_ = "<font color=\'" + MessageReceive.parseColor(_loc21_) + "\'>" + _loc19_ + "</font>";
                        MainData.getInstance().userData.gem_exp = MainData.getInstance().userData.gem_exp + _loc17_;
                        sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":StringUtil.substitute(Globalization.getString("explore.71"),_loc19_,_loc17_)});
                        sendNotification(NoticeConst.SC_TOPSPEED_EXPLORE_EFFECT,{"getExp":_loc17_});
                     }
                  }
               }
               else
               {
                  _loc22_ = _loc7_.item_template_id;
                  _loc9_ = ItemManager.getInstance().getItemTemplate(_loc22_).name;
                  _loc23_ = int(ItemManager.getInstance().getItemTemplate(_loc22_).quality);
                  _loc24_ = uint(ItemQualityInfo.getQualityColor(_loc23_));
                  _loc9_ = "<font color=\'" + MessageReceive.parseColor(_loc24_) + "\'>" + _loc9_ + "</font>";
                  data.items.push(_loc7_);
                  this.hasNewGem = true;
               }
            }
            _loc10_ = "";
            _loc11_ = new Label("");
            _loc12_ = 0;
            if(_loc8_ != -1)
            {
               data.pos[_loc8_] = 1;
               _loc25_ = ExploreData.instance.getSceneNameByPos(_loc8_);
               _loc25_ = "<font color=" + ExploreUtil.getSceneColor(_loc2_) + ">" + _loc25_ + "</font>";
               if(ExploreTopSpeedWindow.SAVE_INFO[0] > 0)
               {
                  _loc10_ = StringUtil.substitute(Globalization.getString("explore.74"),_loc25_);
               }
               else
               {
                  _loc10_ = StringUtil.substitute(Globalization.tansuotishi1,_loc9_,_loc25_);
               }
            }
            else if(ExploreTopSpeedWindow.SAVE_INFO[0] <= 0)
            {
               _loc10_ = StringUtil.substitute(Globalization.tansuotishi2,_loc9_);
            }
            else
            {
               _loc10_ = "";
            }
            _loc11_.htmlText = _loc10_;
            _loc12_ = _loc11_.width - 109 >> 1;
            _loc11_ = null;
            _loc5_.x -= Math.abs(_loc12_);
            _loc5_.y -= 36;
            _loc6_ = _loc2_ == this.preScenePos ? true : false;
            this.preScenePos = _loc2_;
            if(_loc10_)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":_loc10_,
                  "textFormat":TextFormatLib.format_0xFFFFFF_14px_bold,
                  "point":_loc5_,
                  "isSameTarget":_loc6_
               });
            }
            sendNotification(NoticeConst.SC_EXPLORE);
            GuideManager.getInstance().nextStep(Step.EXPLORE,1);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.tansuoshibai,
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
      }
      
      private function onSaleHandler(param1:SocketDataEvent) : void
      {
         var _loc8_:* = 0;
         var _loc9_:String = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_SALE_ITEM,this.onSaleHandler);
         var _loc2_:String = String(param1.data);
         var _loc3_:Array = param1.callbackParames[0];
         var _loc4_:Array = param1.callbackParames[1];
         var _loc5_:int = int(_loc3_.length);
         var _loc6_:int = 0;
         var _loc7_:Array = param1.callbackParames[2];
         if(_loc2_ == "ok")
         {
            if(this.itemsInfo.length != 0 && _loc3_.length != 0)
            {
               _loc8_ = int(_loc5_ - 1);
               while(_loc8_ >= 0)
               {
                  _loc9_ = this.itemsInfo[_loc3_[_loc8_]].item_template_id;
                  _loc6_ = int(ItemManager.getInstance().getItemTemplate(_loc9_).sellNum);
                  MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + _loc6_;
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":StringUtil.substitute(Globalization.maichubaoshibeili,_loc6_),
                     "textFormat":TextFormatLib.format_Verdana_0xFFFFFF_12px,
                     "point":_loc7_[_loc3_[_loc8_]]
                  });
                  data.items.splice(_loc3_[_loc8_],1);
                  _loc8_--;
               }
            }
            sendNotification(NoticeConst.SC_SALE_PLAY,_loc3_);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.wupinbucunzai,
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
      }
      
      private function onGoldExploreHandler(param1:SocketDataEvent) : void
      {
         var _loc4_:Object = null;
         var _loc5_:String = null;
         var _loc6_:String = null;
         var _loc7_:int = 0;
         var _loc8_:uint = 0;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:String = null;
         var _loc12_:int = 0;
         var _loc13_:uint = 0;
         var _loc14_:String = null;
         var _loc15_:int = 0;
         var _loc16_:uint = 0;
         var _loc17_:String = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GOLD_EXPLORE,this.onGoldExploreHandler);
         var _loc2_:int = int(param1.callbackParames[0]);
         var _loc3_:int = int(param1.callbackParames[1]);
         if(param1.data.ret == "ok")
         {
            data.pos[_loc2_] = 1;
            _loc4_ = param1.data.item;
            if(_loc4_ != null)
            {
               if(ExploreTopSpeedWindow.SAVE_INFO[0] > 0)
               {
                  if(_loc4_ != 0)
                  {
                     _loc6_ = _loc4_.item_template_id;
                     _loc5_ = ItemManager.getInstance().getItemTemplate(_loc6_).name;
                     _loc7_ = int(ItemManager.getInstance().getItemTemplate(_loc6_).quality);
                     _loc8_ = uint(ItemQualityInfo.getQualityColor(_loc7_));
                     _loc5_ = "<font color=\'" + MessageReceive.parseColor(_loc8_) + "\'>" + _loc5_ + "</font>";
                     data.items.push(_loc4_);
                     this.hasNewGem = true;
                  }
                  else
                  {
                     _loc9_ = int(param1.data.trash_belly);
                     _loc10_ = int(param1.data.gem_exp);
                     if(_loc9_ > 0)
                     {
                        MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + _loc9_;
                        sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":StringUtil.substitute(Globalization.getString("explore.67"),_loc9_)});
                     }
                     if(_loc10_ > 0)
                     {
                        _loc11_ = param1.data.item_tpl_id;
                        _loc5_ = ItemManager.getInstance().getItemTemplate(_loc11_).name;
                        _loc12_ = int(ItemManager.getInstance().getItemTemplate(_loc11_).quality);
                        _loc13_ = uint(ItemQualityInfo.getQualityColor(_loc12_));
                        _loc5_ = "<font color=\'" + MessageReceive.parseColor(_loc13_) + "\'>" + _loc5_ + "</font>";
                        MainData.getInstance().userData.gem_exp = MainData.getInstance().userData.gem_exp + _loc10_;
                        sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":StringUtil.substitute(Globalization.getString("explore.71"),_loc5_,_loc10_)});
                        sendNotification(NoticeConst.SC_TOPSPEED_EXPLORE_EFFECT,{"getExp":_loc10_});
                     }
                  }
               }
               else
               {
                  _loc14_ = _loc4_.item_template_id;
                  _loc5_ = ItemManager.getInstance().getItemTemplate(_loc14_).name;
                  _loc15_ = int(ItemManager.getInstance().getItemTemplate(_loc14_).quality);
                  _loc16_ = uint(ItemQualityInfo.getQualityColor(_loc15_));
                  _loc5_ = "<font color=\'" + MessageReceive.parseColor(_loc16_) + "\'>" + _loc5_ + "</font>";
                  data.items.push(_loc4_);
                  this.hasNewGem = true;
               }
            }
            if(ExploreTopSpeedWindow.SAVE_INFO[0] == 0)
            {
               _loc17_ = ExploreData.instance.getSceneNameByPos(_loc2_);
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":StringUtil.substitute(Globalization.tansuochangjingkaiqi,_loc17_,_loc5_),
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
            }
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc3_;
            sendNotification(NoticeConst.SC_GOLD_EXPLORE);
         }
      }
      
      private function onGetItemHandler(param1:SocketDataEvent) : void
      {
         var _loc4_:* = undefined;
         var _loc5_:Item = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GET_ITEM,this.onGetItemHandler);
         var _loc2_:String = String(param1.data.ret);
         var _loc3_:Object = param1.data.grid;
         if(param1.data != "err")
         {
            if(_loc3_ != null && _loc3_.length != 0)
            {
               for(_loc4_ in _loc3_)
               {
                  _loc5_ = ItemManager.getInstance().getItemInstanceByID(_loc3_[_loc4_].item_id);
                  MainData.getInstance().bagData.setGridItem(_loc4_,_loc5_);
                  this._getItemsArr.push(_loc3_[_loc4_].item_id);
               }
               data.items = param1.data.items;
               sendNotification(NoticeConst.SC_GET_ITEM);
            }
            if(_loc2_ == "bag")
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.beibaoyimanshiqu,
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
            }
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.beibaoyimanshiqu,
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
      }
      
      private function getGemIntegralBack(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GEM_INTEGRAL_POINT,this.getGemIntegralBack);
         if(param1.data != "err")
         {
            this.gemIntegral = Number(param1.data.score);
            this.gemCream = Number(param1.data.elite);
            sendNotification(NoticeConst.SC_GEM_INTEGRAL_POINT,{
               "gemIntegral":this.gemIntegral,
               "gemCream":this.gemCream
            });
         }
      }
      
      private function onExchangeHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:* = undefined;
         var _loc4_:Array = null;
         var _loc5_:String = null;
         var _loc6_:uint = 0;
         var _loc7_:Array = null;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:String = null;
         var _loc11_:String = null;
         var _loc12_:Item = null;
         var _loc13_:String = null;
         var _loc14_:int = 0;
         var _loc15_:String = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GEM_EXCHANGE,this.onExchangeHandler);
         if(param1.data.exchange_success)
         {
            _loc2_ = param1.data.bag_modify;
            for(_loc3_ in _loc2_)
            {
               _loc12_ = ItemFactory.creatItem(_loc2_[_loc3_]);
               MainData.getInstance().bagData.setGridItem(_loc3_,_loc12_);
            }
            _loc4_ = param1.callbackParames[0];
            _loc5_ = String(param1.callbackParames[1]);
            this.gemIntegral -= int(param1.callbackParames[2]);
            this.gemCream -= int(param1.callbackParames[3]);
            _loc6_ = uint(ItemQualityInfo.getQualityColor(6));
            _loc7_ = [];
            for each(_loc8_ in _loc4_)
            {
               _loc13_ = ItemManager.getInstance().getItemInstanceByID(_loc8_).name;
               _loc13_ = "<font color=\'" + MessageReceive.parseColor(_loc6_) + "\'>" + _loc13_ + "</font>";
               _loc14_ = int(ItemManager.getInstance().getItemInstanceByID(_loc8_).quality);
               _loc15_ = StringUtil.substitute(Globalization.getString("explore.43"),_loc14_,_loc13_);
               _loc7_.push(_loc15_);
            }
            _loc9_ = int(ItemManager.getInstance().getItemTemplate(_loc5_).quality);
            _loc10_ = ItemManager.getInstance().getItemTemplate(_loc5_).name;
            _loc10_ = "<font color=\'" + MessageReceive.parseColor(_loc6_) + "\'>" + _loc10_ + "</font>";
            _loc11_ = "";
            switch(_loc7_.length)
            {
               case 1:
                  _loc11_ = StringUtil.substitute(Globalization.getString("explore.40"),_loc7_[0],_loc9_,_loc10_);
                  break;
               case 2:
                  _loc11_ = StringUtil.substitute(Globalization.getString("explore.41"),_loc7_[0],_loc7_[1],_loc9_,_loc10_);
                  break;
               case 3:
                  _loc11_ = StringUtil.substitute(Globalization.getString("explore.42"),_loc7_[0],_loc7_[1],_loc7_[2],_loc9_,_loc10_);
            }
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc11_,
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            sendNotification(NoticeConst.SC_EXCHANGE_GEM,{
               "gemIntegral":this.gemIntegral,
               "gemCream":this.gemCream
            });
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("explore.39"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
      }
   }
}

