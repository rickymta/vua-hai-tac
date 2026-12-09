package town.mvc.view
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import game.manager.AssetManager;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.module.IModulePart;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.utils.AutoLoadBmp;
   import train.com.extra.moveUtils.MoveMax;
   
   public class TownSmallMap extends UISprite implements IModulePart
   {
      
      private var npcImgdata:BitmapData;
      
      private var roleImgdata:BitmapData;
      
      private var teleportImgdata:BitmapData;
      
      private var content:UISprite;
      
      private var w:int = 155;
      
      private var h:int = 44;
      
      private var sx:Number;
      
      private var sy:Number;
      
      private var curNpcXmlList:XMLList;
      
      private var dic_role:Object;
      
      private var top:UISprite;
      
      private var hero:TownIcon;
      
      private var lblMapName:Label;
      
      private var lowBg:AutoLoadBmp;
      
      private var smallBg:AutoLoadBmp;
      
      private var m:TownSmallMapMediator;
      
      private var bgImgdata:Bitmap;
      
      public function TownSmallMap()
      {
         super();
         this.m = new TownSmallMapMediator(null,this);
         this.mouseEnabled = false;
         this.init();
      }
      
      private function init() : void
      {
         this.bgImgdata = AssetManager.getImg("TownSmallMapBg");
         addChild(this.bgImgdata);
         this.lowBg = new AutoLoadBmp();
         addChild(this.lowBg);
         this.smallBg = new AutoLoadBmp();
         addChild(this.smallBg);
         this.npcImgdata = AssetManager.getImgData("TownM4");
         this.roleImgdata = AssetManager.getImgData("TownM2");
         this.teleportImgdata = AssetManager.getImgData("TownM1");
         this.content = new UISprite();
         this.content.mouseEnabled = false;
         this.smallBg.x = this.content.x = 7;
         this.smallBg.y = this.content.y = 44;
         addChild(this.content);
         this.top = new UISprite();
         addChild(this.top);
         this.top.y = this.content.y;
         this.top.x = this.content.x;
         this.top.mouseEnabled = false;
         this.hero = new TownIcon();
         this.hero.type = TownIconType.hero;
         this.hero.bodySkin = AssetManager.getImgData("TownM2");
         this.top.addChild(this.hero);
         this.lowBg.y = this.top.y;
         this.lblMapName = new Label("",TextFormatLib.format_0xFFF5CE_12px,[FilterLib.glow_0x272727]);
         addChild(this.lblMapName);
         this.lblMapName.y = 2;
         this.lblMapName.mouseEnabled = false;
         this.lblMapName.mouseWheelEnabled = false;
      }
      
      public function initData(param1:int, param2:int, param3:int, param4:String, param5:String) : void
      {
         var icon:TownIcon = null;
         var xml:XML = null;
         var tXml:XMLList = null;
         var item:XML = null;
         var mapId:int = param1;
         var mapWidth:int = param2;
         var mapHeight:int = param3;
         var heroName:String = param4;
         var mapName:String = param5;
         this.clear();
         this.sx = this.w / mapWidth;
         this.sy = this.h / mapHeight;
         this.dic_role = {};
         this.lblMapName.text = XmlManager.townConf[mapId].@townName;
         this.smallBg.setUrl(UrlManager.getSmallMapBg(mapId));
         this.curNpcXmlList = XmlManager.getXml("npc").elements().(@mapid == mapId);
         this.hero.tips = heroName;
         this.lblMapName.x = this.bgImgdata.width - this.lblMapName.width >> 1;
         for each(xml in this.curNpcXmlList)
         {
            this.addPlayer(xml.@id,xml.@tx,xml.@ty,this.npcImgdata,xml.@npcName,TownIconType.npc).updateHeader();
         }
         tXml = XmlManager.teleportConf.elements().(@mapid == mapId);
         for each(item in tXml)
         {
            this.addPlayer("tel" + item.@id,item.@tx,item.@ty,this.teleportImgdata,item.@name,TownIconType.teleport);
         }
         this.sortDepth();
      }
      
      private function sortDepth() : void
      {
         var _loc1_:int = 0;
         var _loc2_:Array = [];
         while(_loc1_ < this.content.numChildren)
         {
            _loc2_.push(this.content.getChildAt(_loc1_));
            _loc1_++;
         }
         _loc2_.sortOn("y",Array.NUMERIC);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_.length)
         {
            if(_loc2_[_loc3_] != this.content.getChildAt(_loc3_))
            {
               this.content.setChildIndex(_loc2_[_loc3_],_loc3_);
            }
            _loc3_++;
         }
      }
      
      private function clear() : void
      {
         this.dic_role = null;
         this.content.clearAllChild(this.content);
      }
      
      private function addPlayer(param1:String, param2:int, param3:int, param4:BitmapData, param5:String, param6:int) : TownIcon
      {
         var _loc7_:TownIcon = new TownIcon();
         _loc7_.x = param2 * 30 * this.sx >> 0;
         _loc7_.y = param3 * 30 * this.sy >> 0;
         _loc7_.tx = param2;
         _loc7_.ty = param3;
         _loc7_.id = param1;
         _loc7_.type = param6;
         _loc7_.tips = param5;
         _loc7_.bodySkin = param4;
         this.content.addChild(_loc7_);
         this.dic_role[param1] = _loc7_;
         return _loc7_;
      }
      
      private function removePlayer(param1:String) : void
      {
         var _loc2_:TownIcon = null;
         if(this.dic_role[param1])
         {
            _loc2_ = this.dic_role[param1] as TownIcon;
            this.content.removeChild(_loc2_);
            _loc2_.dispose();
            delete this.dic_role[param1];
         }
      }
      
      public function updateHeroXY(param1:int, param2:int) : void
      {
         this.hero.x = param1 * this.sx >> 0;
         this.hero.y = param2 * this.sy >> 0;
      }
      
      public function heroToXY(param1:int, param2:int, param3:int) : void
      {
         param1 *= this.sx;
         param2 *= this.sy;
         MoveMax.killTweensOf(this.hero,true);
         MoveMax.to(this.hero,param3,param1,param2);
      }
      
      public function refreshHead(param1:Object) : void
      {
         var _loc2_:String = null;
         for(_loc2_ in param1)
         {
            if(TownIcon(this.dic_role[_loc2_]))
            {
               TownIcon(this.dic_role[_loc2_]).updateHeader();
            }
         }
      }
      
      public function show(param1:Object) : void
      {
         this.initData(param1.mapId,param1.mapWidth,param1.mapHeight,param1.heroName,param1.mapName);
         AppFacade.instance.registerMediator(this.m);
         this.updatePos();
         this.visible = true;
      }
      
      public function updatePos() : void
      {
         this.x = Core.stgW - 170;
         this.y = 20;
      }
      
      public function close() : void
      {
         AppFacade.instance.removeMediator(TownSmallMapMediator.NAME);
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.removeMediator(TownSmallMapMediator.NAME);
         this.npcImgdata = null;
         this.roleImgdata = null;
         this.teleportImgdata = null;
         this.curNpcXmlList = null;
         this.lowBg = null;
         this.hero = null;
         this.dic_role = null;
         this.m = null;
         super.dispose();
      }
   }
}

