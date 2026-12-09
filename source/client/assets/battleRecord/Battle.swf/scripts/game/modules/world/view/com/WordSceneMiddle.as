package game.modules.world.view.com
{
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.data.MainData;
   import game.manager.AssetManager;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import game.modules.town.TownType;
   import game.modules.world.utils.WordMapUtil;
   import game.modules.world.view.events.WorldEvent;
   import game.modules.world.view.tips.WorldMapItemTips;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.Core;
   import mmo.ext.filter.TransFormLib;
   import mmo.ui.control.UISprite;
   import mmo.utils.AutoLoadBmp;
   import util.Globalization;
   
   public class WordSceneMiddle extends UISprite
   {
      
      private var _listMC:MovieClip;
      
      private var _townItemOffset:int = 55;
      
      private var _headerMc:MovieClip;
      
      private var _portHeaderMc:MovieClip;
      
      private var _headerKey:uint;
      
      public var mapData:Object;
      
      public var time:Number = 0.6;
      
      public var curMapid:int;
      
      public function WordSceneMiddle()
      {
         super();
         this.init();
      }
      
      public function set lock(param1:Boolean) : void
      {
         this.mouseChildren = this.mouseEnabled = param1;
      }
      
      public function init() : void
      {
         this._portHeaderMc = AssetManager.getMc("world.HeroHeader7");
         this._portHeaderMc.stop();
         this._portHeaderMc.mouseChildren = false;
         this._portHeaderMc.mouseEnabled = false;
      }
      
      public function initHeaderMc() : void
      {
         if(this._headerMc)
         {
            this._headerMc.stop();
            this._headerMc.parent && this._headerMc.parent.removeChild(this._headerMc);
            this._headerMc = null;
         }
         var _loc1_:int = MainData.getInstance().userData.utid;
         this._headerMc = AssetManager.getMc("world.HeroHeader" + _loc1_);
         this._headerMc.mouseChildren = false;
         this._headerMc.mouseEnabled = false;
         this.stopHeader(this._headerMc);
      }
      
      private function initAll() : void
      {
         var _loc2_:MovieClip = null;
         var _loc3_:int = 0;
         var _loc4_:XML = null;
         var _loc5_:AutoLoadBmp = null;
         var _loc1_:int = 0;
         while(_loc1_ < this._listMC.numChildren)
         {
            _loc2_ = this._listMC.getChildAt(_loc1_) as MovieClip;
            _loc2_.addEventListener(MouseEvent.ROLL_OVER,this.mouseOver);
            _loc2_.addEventListener(MouseEvent.ROLL_OUT,this.mouseOut);
            _loc2_.addEventListener(MouseEvent.CLICK,this.mouseClick);
            if(_loc2_.name.indexOf("res") != -1)
            {
               _loc2_["uid"] = int(_loc2_.name.replace("res",""));
               _loc2_["type"] = WorldItemType.res;
               _loc3_ = int(_loc2_["uid"]);
               _loc4_ = WordMapUtil.getWordResItem(_loc3_);
               _loc2_["tName"].text = _loc4_.@resName;
               _loc5_ = new AutoLoadBmp();
               _loc2_["flag"]["gicon"] = _loc5_;
               MovieClip(_loc2_["flag"]).addChild(_loc5_);
            }
            else if(_loc2_.name.indexOf("town") != -1)
            {
               _loc2_["uid"] = int(_loc2_.name.replace("town",""));
               _loc2_["type"] = WorldItemType.town;
               _loc3_ = int(_loc2_["uid"]);
               _loc4_ = WordMapUtil.getTownItem(_loc3_);
               _loc2_["tName"].text = _loc4_.@townName;
               _loc2_["level"].text = _loc4_.@level;
            }
            else if(_loc2_.name.indexOf("port") != -1)
            {
               _loc2_["uid"] = int(_loc2_.name.replace("port",""));
               _loc2_["type"] = WorldItemType.port;
               _loc3_ = int(_loc2_["uid"]);
               _loc4_ = WordMapUtil.getSeaPortItem(_loc3_);
               _loc2_["tName"].text = _loc4_.@portName;
            }
            else if(_loc2_.name.indexOf("exit") != -1)
            {
               _loc2_["uid"] = int(_loc2_.name.replace("exit",""));
               _loc2_["type"] = WorldItemType.exit;
            }
            _loc1_++;
         }
      }
      
      private function stopAll() : void
      {
         var _loc2_:MovieClip = null;
         var _loc1_:int = 0;
         while(_loc1_ < this._listMC.numChildren)
         {
            _loc2_ = this._listMC.getChildAt(_loc1_) as MovieClip;
            switch(int(_loc2_["type"]))
            {
               case WorldItemType.port:
                  this.stopPort(_loc2_);
                  break;
               case WorldItemType.res:
                  this.stopRes(_loc2_);
                  break;
               case WorldItemType.town:
                  this.stopTown(_loc2_);
                  break;
               case WorldItemType.exit:
                  this.stopExit(_loc2_);
            }
            _loc1_++;
         }
      }
      
      public function goExit(param1:int) : void
      {
         var _loc2_:MovieClip = this._listMC.getChildByName("exit" + param1) as MovieClip;
         this.clickExit(_loc2_);
      }
      
      public function goTown(param1:int) : void
      {
         var _loc2_:MovieClip = this._listMC.getChildByName("town" + param1) as MovieClip;
         this.clickTown(_loc2_);
      }
      
      public function updateRes(param1:Object) : void
      {
         var _loc4_:Object = null;
         var _loc2_:int = int(param1[0]);
         var _loc3_:Object = param1[1];
         if(_loc3_.guild_id)
         {
            this.mapData["world_resource_infos"][_loc2_] = _loc3_;
         }
         else
         {
            _loc4_ = this.mapData["world_resource_infos"];
            delete _loc4_[_loc2_];
         }
         if(!this._listMC.getChildByName("res" + _loc2_))
         {
            return;
         }
         this.checkRes(this._listMC.getChildByName("res" + _loc2_) as MovieClip);
      }
      
      private function mouseOver(param1:MouseEvent) : void
      {
         var _loc3_:Point = null;
         var _loc5_:XML = null;
         var _loc6_:String = null;
         var _loc2_:MovieClip = param1.currentTarget as MovieClip;
         var _loc4_:int = int(_loc2_["uid"]);
         switch(_loc2_["type"])
         {
            case WorldItemType.port:
               _loc5_ = WordMapUtil.getSeaPortItem(_loc4_);
               if(WordMapUtil.isParentPort(_loc4_))
               {
                  _loc6_ = _loc5_.@portName + "  " + _loc5_.@level;
               }
               else if(WordMapUtil.isNeutralPort(_loc4_))
               {
                  _loc6_ = Globalization.suoshuzhenyin + " " + Globalization.zhongli;
               }
               else
               {
                  _loc6_ = Globalization.suoshuzhenyin + " " + Globalization.qita;
               }
               _loc3_ = this.localToGlobal(new Point(_loc2_.x + _loc2_.width - this._townItemOffset,_loc2_.y));
               WorldMapItemTips.instance.showText(_loc6_,_loc3_.x,_loc3_.y);
               break;
            case WorldItemType.res:
               break;
            case WorldItemType.town:
               _loc5_ = WordMapUtil.getTownItem(_loc4_);
               if(Boolean(_loc2_["ismove"]))
               {
                  _loc6_ = _loc5_.@townName + " " + _loc5_.@level;
               }
               else
               {
                  _loc6_ = _loc5_.@townName + "  \n" + Globalization.getString("Gl.102") + "\n" + _loc5_.@conditionDesc.split("|").join("\n");
               }
               _loc3_ = this.localToGlobal(new Point(_loc2_.x + _loc2_.width - this._townItemOffset,_loc2_.y));
               WorldMapItemTips.instance.showText(_loc6_,_loc3_.x,_loc3_.y);
               break;
            case WorldItemType.exit:
               _loc5_ = WordMapUtil.getExitItem(_loc4_);
               _loc6_ = _loc5_.@tips;
               _loc3_ = this.localToGlobal(new Point(_loc2_.x + _loc2_.width - this._townItemOffset,_loc2_.y));
               WorldMapItemTips.instance.showText(_loc6_,_loc3_.x,_loc3_.y);
         }
      }
      
      private function clickTown(param1:MovieClip) : void
      {
         var _loc3_:ModuleParams = null;
         var _loc2_:int = int(param1["uid"]);
         if(MainData.getInstance().cityData.alreadyGoInTown(_loc2_) || _loc2_ == MainData.getInstance().userData.last_town_id)
         {
            this.enterTown(_loc2_);
            return;
         }
         if(!Boolean(param1["ismove"]))
         {
            return;
         }
         if(WordMapUtil.getTownItem(_loc2_).@townType == TownType.goIn)
         {
            this.enterTown(_loc2_);
            return;
         }
         if(!MainData.getInstance().userData.group_id && Boolean(int(XmlManager.townConf[_loc2_].@isSelectCamp)))
         {
            _loc3_ = new ModuleParams(ModuleName.module_selectCamp);
            _loc3_.isCenter = true;
            _loc3_.data = _loc2_;
            AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,_loc3_);
            return;
         }
         AppFacade.instance.sendNotification(NoticeConst.CS_CITY_MOVEINTOWN,_loc2_);
      }
      
      private function clickExit(param1:MovieClip) : void
      {
         var wevent:WorldEvent = null;
         var itemMc:MovieClip = param1;
         var dataXml:XML = WordMapUtil.getExitItem(itemMc["uid"]);
         var toMC:MovieClip = this._listMC.getChildByName("exit" + dataXml.@id) as MovieClip;
         var eventdata:Object = {
            "mapid":dataXml.@tomapid,
            "exitid":dataXml.@toexitid
         };
         wevent = new WorldEvent(eventdata,WorldEvent.switchMap);
         if(itemMc.contains(this._headerMc))
         {
            this.hideHero(function():void
            {
               dispatchEvent(wevent);
            });
         }
         else
         {
            this.hideHero(function():void
            {
               var np:Point;
               itemMc.addChild(_headerMc);
               np = addHeroToExit(itemMc["uid"],function():void
               {
                  dispatchEvent(wevent);
               });
               dispatchEvent(new WorldEvent({"np":np},WorldEvent.lookAt));
            });
         }
      }
      
      private function mouseClick(param1:MouseEvent) : void
      {
         var _loc2_:ModuleParams = null;
         var _loc3_:MovieClip = null;
         var _loc4_:XML = null;
         var _loc5_:Object = null;
         _loc3_ = param1.currentTarget as MovieClip;
         switch(_loc3_["type"])
         {
            case WorldItemType.port:
               AppFacade.instance.sendNotification(NoticeConst.AUTOWAY_CLEAR);
               if(WordMapUtil.isParentPort(_loc3_["uid"]))
               {
                  _loc2_ = new ModuleParams(ModuleName.module_GroupPortCampWindow,ModuleParams.act_Open);
                  _loc2_.isCenter = true;
                  _loc2_.isModel = false;
                  _loc2_.data = {"id":_loc3_["uid"]};
                  AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
               }
               else
               {
                  _loc2_ = new ModuleParams(ModuleName.module_PortCampWindow,ModuleParams.act_Open);
                  _loc2_.isCenter = true;
                  _loc2_.isModel = false;
                  _loc2_.data = {"id":_loc3_["uid"]};
                  AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
               }
               break;
            case WorldItemType.res:
               _loc2_ = new ModuleParams(ModuleName.module_worldResourceWindow,ModuleParams.act_Open);
               _loc2_.isCenter = true;
               _loc2_.isModel = false;
               _loc2_.data = {"id":_loc3_["uid"]};
               _loc5_ = this.mapData["world_resource_infos"][_loc3_["uid"]];
               if(_loc5_)
               {
                  _loc2_.data.guild_id = _loc5_.guild_id;
                  _loc2_.data.guild_name = _loc5_.guild_name;
               }
               AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
               break;
            case WorldItemType.town:
               AppFacade.instance.sendNotification(NoticeConst.AUTOWAY_CLEAR);
               this.clickTown(_loc3_);
               break;
            case WorldItemType.exit:
               AppFacade.instance.sendNotification(NoticeConst.AUTOWAY_CLEAR);
               this.clickExit(_loc3_);
         }
      }
      
      public function checkPortMc() : void
      {
         var _loc2_:XML = null;
         var _loc3_:MovieClip = null;
         this._portHeaderMc.parent && this._portHeaderMc.parent.removeChild(this._portHeaderMc);
         this._portHeaderMc.stop();
         var _loc1_:String = MainData.getInstance().userData.curSeaPort.toString();
         if(!_loc1_)
         {
            return;
         }
         for each(_loc2_ in XmlManager.seaPortConf)
         {
            if(String(_loc2_.@childPort).split(",").indexOf(_loc1_) != -1)
            {
               _loc1_ = _loc2_.@portId;
               break;
            }
         }
         _loc3_ = this._listMC.getChildByName("port" + _loc1_) as MovieClip;
         if(!_loc3_)
         {
            trace("mc不存在",_loc1_);
            return;
         }
         var _loc4_:int = MainData.getInstance().shipData.boat_type;
         this._portHeaderMc.gotoAndStop(_loc4_);
         _loc3_.addChild(this._portHeaderMc);
      }
      
      public function enterTown(param1:int) : void
      {
         var mc:MovieClip = null;
         var run:Function = null;
         var townid:int = param1;
         run = function():void
         {
            AppFacade.instance.sendNotification(NoticeConst.ENTER_TOWN,townid);
         };
         mc = this._listMC.getChildByName("town" + townid) as MovieClip;
         if(mc.contains(this._headerMc))
         {
            run();
         }
         else
         {
            this.hideHero(function():void
            {
               mc.addChild(_headerMc);
               var _loc1_:Point = addHeroToTown(mc["uid"],run);
               dispatchEvent(new WorldEvent({"np":_loc1_},WorldEvent.lookAt));
            });
         }
      }
      
      public function stopPlay() : void
      {
         if(this._headerMc)
         {
            this.stopHeader(this._headerMc);
            Core.frameAdv.clearForId(this._headerKey);
            this._headerMc.parent && this._headerMc.parent.removeChild(this._headerMc);
         }
      }
      
      private function mouseOut(param1:MouseEvent) : void
      {
         var _loc2_:DisplayObject = param1.currentTarget as DisplayObject;
         _loc2_.transform.colorTransform = TransFormLib.normal;
         WorldMapItemTips.instance.hide();
      }
      
      private function checkTown(param1:MovieClip) : void
      {
         this.stopTown(param1);
         var _loc2_:int = int(param1["uid"]);
         var _loc3_:XML = WordMapUtil.getTownItem(_loc2_);
         var _loc4_:Boolean = false;
         if(_loc3_.@showForceId != "")
         {
            _loc4_ = WordMapUtil.isfinishForce(_loc3_.@showForceId);
         }
         else
         {
            _loc4_ = true;
         }
         param1["ismove"] = WordMapUtil.canMoveForTown(_loc2_);
         if(_loc4_)
         {
            param1.visible = true;
         }
      }
      
      private function stopExit(param1:MovieClip) : void
      {
         param1.stop();
         param1.visible = false;
      }
      
      private function checkExit(param1:MovieClip) : void
      {
         this.stopExit(param1);
         var _loc2_:int = int(param1["uid"]);
         var _loc3_:XML = WordMapUtil.getExitItem(_loc2_);
         var _loc4_:Boolean = false;
         if(_loc3_.@showForceId != "")
         {
            _loc4_ = WordMapUtil.isfinishForce(_loc3_.@showForceId);
         }
         else
         {
            _loc4_ = true;
         }
         if(_loc4_)
         {
            param1.visible = true;
            param1.play();
         }
      }
      
      private function checkPort(param1:MovieClip) : void
      {
         this.stopPort(param1);
         var _loc2_:int = int(param1["uid"]);
         var _loc3_:XML = WordMapUtil.getTownForPort(_loc2_);
         var _loc4_:XML = WordMapUtil.getSeaPortItem(_loc2_);
         var _loc5_:Boolean = false;
         if(_loc3_.@showForceId != "")
         {
            _loc5_ = WordMapUtil.isfinishForce(_loc3_.@showForceId);
         }
         else
         {
            _loc5_ = true;
         }
         param1["ismove"] = WordMapUtil.canMoveForTown(_loc3_.@townId);
         if(_loc5_)
         {
            param1.visible = true;
            if(!WordMapUtil.isParentPort(_loc2_))
            {
               if(WordMapUtil.isNeutralPort(_loc2_))
               {
               }
            }
         }
      }
      
      public function initListMc(param1:int) : void
      {
         this._listMC = AssetManager.getMc("world.WorldSceneList" + param1);
         addChildAt(this._listMC,0);
         this.curMapid = param1;
      }
      
      public function show(param1:int) : void
      {
         var _loc3_:MovieClip = null;
         this.stopPlay();
         if(this._listMC)
         {
            this.stopAll();
            if(this.curMapid != param1)
            {
               removeChild(this._listMC);
               this._listMC = null;
            }
         }
         this.curMapid = param1;
         if(!this._listMC)
         {
            this._listMC = AssetManager.getMc("world.WorldSceneList" + param1);
         }
         addChildAt(this._listMC,0);
         this.initAll();
         var _loc2_:int = 0;
         while(_loc2_ < this._listMC.numChildren)
         {
            _loc3_ = this._listMC.getChildAt(_loc2_) as MovieClip;
            switch(int(_loc3_["type"]))
            {
               case WorldItemType.port:
                  this.checkPort(_loc3_);
                  break;
               case WorldItemType.res:
                  this.checkRes(_loc3_);
                  break;
               case WorldItemType.town:
                  this.checkTown(_loc3_);
                  break;
               case WorldItemType.exit:
                  this.checkExit(_loc3_);
            }
            _loc2_++;
         }
         this.checkPortMc();
      }
      
      public function close() : void
      {
         this.stopPlay();
         this.stopAll();
         this._headerMc.stop();
      }
      
      private function checkRes(param1:MovieClip) : void
      {
         var _loc3_:int = 0;
         var _loc4_:Object = null;
         var _loc2_:XML = WordMapUtil.getWordResItem(param1["uid"]);
         if(MainData.getInstance().groupData.roleModle.level >= int(_loc2_.@needLevel))
         {
            _loc3_ = int(param1["uid"]);
            _loc4_ = this.mapData["world_resource_infos"][_loc3_];
            param1.visible = true;
            if(_loc4_)
            {
               param1["flag"].visible = true;
               param1["guild_txt"].visible = true;
               param1["guild_txt"].text = "<" + _loc4_.guild_name + ">";
               param1["flag"].stop();
               AutoLoadBmp(param1["flag"]["gicon"]).setUrl(UrlManager.getEmblemSmallUrl(_loc4_.guild_emblem));
            }
            else
            {
               param1["flag"].stop();
               param1["flag"].visible = false;
               param1["guild_txt"].visible = false;
            }
         }
         else
         {
            this.stopRes(param1);
         }
      }
      
      public function hideHero(param1:Function) : void
      {
         this.stopHeader(this._headerMc);
         var _loc2_:MovieClip = this._headerMc["worldHeroHide"] as MovieClip;
         Core.frameAdv.clearForId(this._headerKey);
         _loc2_.gotoAndPlay(1);
         _loc2_.visible = true;
         this._headerKey = Core.frameAdv.delayedCall(_loc2_.totalFrames,param1);
      }
      
      public function addHeroToExit(param1:int, param2:Function) : Point
      {
         var np:Point;
         var mc:MovieClip;
         var showMc:MovieClip;
         var exitId:int = param1;
         var complete:Function = param2;
         this.stopHeader(this._headerMc);
         Core.frameAdv.clearForId(this._headerKey);
         np = null;
         mc = this._listMC.getChildByName("exit" + exitId) as MovieClip;
         mc.addChild(this._headerMc);
         showMc = this._headerMc["worldHeroShow"] as MovieClip;
         showMc.gotoAndPlay(1);
         showMc.visible = true;
         this._headerKey = Core.frameAdv.delayedCall(showMc.totalFrames,function():void
         {
            stopHeader(_headerMc);
            _headerMc["worldHeroPos"].visible = true;
            MovieClip(_headerMc["worldHeroPos"]).gotoAndPlay(1);
            complete();
         });
         np = new Point(mc.x,mc.y);
         return np;
      }
      
      public function addHeroToTown(param1:int, param2:Function) : Point
      {
         this.stopHeader(this._headerMc);
         Core.frameAdv.clearForId(this._headerKey);
         var _loc3_:Point = null;
         var _loc4_:MovieClip = this._listMC.getChildByName("town" + param1) as MovieClip;
         _loc4_.addChild(this._headerMc);
         var _loc5_:MovieClip = this._headerMc["worldHeroShow"] as MovieClip;
         _loc5_.visible = true;
         _loc5_.gotoAndPlay(1);
         this._headerKey = Core.frameAdv.delayedCall(_loc5_.totalFrames,param2);
         return new Point(_loc4_.x,_loc4_.y);
      }
      
      public function getHeroHeaderNp(param1:int) : Point
      {
         var _loc2_:MovieClip = this._listMC.getChildByName("town" + param1) as MovieClip;
         if(!_loc2_)
         {
            return null;
         }
         return new Point(_loc2_.x,_loc2_.y);
      }
      
      public function addHeroHeader(param1:int) : Point
      {
         var _loc2_:MovieClip = null;
         this.stopHeader(this._headerMc);
         Core.frameAdv.clearForId(this._headerKey);
         if(this._headerMc.parent)
         {
            _loc2_ = this._headerMc.parent as MovieClip;
            _loc2_["inIcon"].visible = false;
            _loc2_["inIcon"].stop();
            _loc2_["mainIcon"].visible = true;
         }
         _loc2_ = this._listMC.getChildByName("town" + param1) as MovieClip;
         if(!_loc2_)
         {
            return null;
         }
         _loc2_.addChild(this._headerMc);
         _loc2_["inIcon"].visible = true;
         _loc2_["inIcon"].play();
         _loc2_["mainIcon"].visible = false;
         this._headerMc["worldHeroPos"].visible = true;
         MovieClip(this._headerMc["worldHeroPos"]).gotoAndPlay(1);
         return new Point(_loc2_.x,_loc2_.y);
      }
      
      private function stopTown(param1:MovieClip) : void
      {
         param1["inIcon"].visible = false;
         param1["inIcon"].stop();
         param1["mainIcon"].visible = true;
         param1.visible = false;
      }
      
      private function stopRes(param1:MovieClip) : void
      {
         param1["flag"].stop();
         param1["flag"].visible = false;
         param1.visible = false;
      }
      
      private function stopHeader(param1:MovieClip) : void
      {
         param1.stop();
         param1["worldHeroShow"].stop();
         param1["worldHeroShow"].visible = false;
         param1["worldHeroHide"].stop();
         param1["worldHeroHide"].visible = false;
         param1["worldHeroPos"].stop();
         param1["worldHeroPos"].visible = false;
      }
      
      private function stopPort(param1:MovieClip) : void
      {
         param1["flag"].visible = false;
         param1["flag"].stop();
         param1.visible = false;
      }
   }
}

