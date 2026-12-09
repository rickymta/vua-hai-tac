package pushtowerfight.view
{
   import flash.events.TextEvent;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import pushtowerfight.model.vo.DataVO;
   import util.Globalization;
   
   public class ReplayItem extends UISprite
   {
      
      public var bigName:Label;
      
      public var smallName:Label;
      
      public var oneReplay:Label;
      
      public var twoReplay:Label;
      
      public var threeReplay:Label;
      
      private var arr:Array = [];
      
      public function ReplayItem()
      {
         super();
         this.bigName = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         addChild(this.bigName);
         this.smallName = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.smallName.x = 110;
         addChild(this.smallName);
         this.oneReplay = new Label("",TextFormatLib.format_0xFF0000_12px_center,[FilterLib.glow_0x272727]);
         this.oneReplay.x = 235;
         addChild(this.oneReplay);
         this.twoReplay = new Label("",TextFormatLib.format_0xFF0000_12px_center,[FilterLib.glow_0x272727]);
         this.twoReplay.x = 285;
         addChild(this.twoReplay);
         var _loc1_:UISkin = UIManager.getUISkin("split_line");
         _loc1_.x = -16;
         _loc1_.y = 20;
         _loc1_.width = 395;
         addChild(_loc1_);
         this.arr.push(this.oneReplay,this.twoReplay,this.threeReplay);
      }
      
      public function setData(param1:Array, param2:DataVO, param3:int, param4:int) : void
      {
         var num:int = 0;
         var i:int = 0;
         var data:Array = param1;
         var dataVo:DataVO = param2;
         var biglevel:int = param3;
         var smallLevel:int = param4;
         var xml:XML = XmlManager.tuitu_army.children().(@armyId == smallLevel)[0];
         this.bigName.text = dataVo.levels[biglevel].name;
         this.smallName.text = xml.@name;
         num = data.length > 3 ? 3 : int(data.length);
         i = 0;
         while(i < num)
         {
            if(data[i])
            {
               this.arr[i].visible = true;
               this.arr[i].htmlText = StringUtil.substitute(Globalization.getString("PushTowerFightTuituPan.16"),data[i],i + 1);
               this.arr[i].addEventListener(TextEvent.LINK,this.onLink);
            }
            else
            {
               this.arr[i].visible = false;
            }
            i++;
         }
      }
      
      private function onLink(param1:TextEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CS_PLAY_BATTLE_RECORD,param1.text);
      }
   }
}

