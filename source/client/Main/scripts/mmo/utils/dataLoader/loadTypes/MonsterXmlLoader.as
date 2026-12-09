package mmo.utils.dataLoader.loadTypes
{
   import flash.events.Event;
   import flash.utils.ByteArray;
   import game.data.group.HeroDataUtil;
   import game.manager.XmlManager;
   
   public class MonsterXmlLoader extends XmlLoader
   {
      
      public function MonsterXmlLoader()
      {
         super();
      }
      
      override protected function completeHandler(param1:Event) : void
      {
         var brForXml:ByteArray;
         var copyData:* = undefined;
         var xml:XML = null;
         var event:Event = param1;
         this.bytesLoaded;
         this.bytesTotal;
         brForXml = ByteArray(urlLoader.data);
         brForXml.position = 0;
         brForXml.uncompress();
         try
         {
            this._data = new XML(brForXml);
            copyData = _data.copy();
            for each(xml in (_data as XML).elements())
            {
               XmlManager.monstersTemplete.appendChild(xml);
            }
            HeroDataUtil.initMonsterDictionaryData(copyData,XmlManager.monstersData);
         }
         catch(err:Error)
         {
            throw new Error("解析xml文件有误:" + this.loadUrl);
         }
         this.dispatchEvent(event);
      }
   }
}

